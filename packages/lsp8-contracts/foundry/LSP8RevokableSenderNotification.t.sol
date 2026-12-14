// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.27;

// foundry
import {Test} from "forge-std/Test.sol";

// interfaces
import {ILSP8IdentifiableDigitalAsset} from "../contracts/ILSP8IdentifiableDigitalAsset.sol";
import {ILSP8Revokable} from "../contracts/extensions/LSP8Revokable/ILSP8Revokable.sol";

// proxy
import {ERC1967Proxy} from "@openzeppelin/contracts/proxy/ERC1967/ERC1967Proxy.sol";

// mocks
import {MockLSP8Revokable} from "./LSP8Revokable.t.sol";
import {MockLSP8RevokableInit} from "./LSP8RevokableInit.t.sol";
import {UniversalReceiverTester} from "./mocks/UniversalReceiverTester.sol";

// errors
import {LSP1NotEnoughGasForNotification} from "@lukso/lsp1-contracts/contracts/LSP1Utils.sol";

// constants
import {_LSP4_TOKEN_TYPE_NFT} from "@lukso/lsp4-contracts/contracts/LSP4Constants.sol";
import {
    _LSP8_TOKENID_FORMAT_NUMBER,
    _TYPEID_LSP8_TOKENSSENDER
} from "../contracts/LSP8Constants.sol";
import {_NOTIFY_TOKEN_SENDER_NO_REVERT_GAS_LIMIT} from "../contracts/extensions/LSP8Revokable/LSP8RevokableConstants.sol";

/// @dev Cheatcode not declared in the version of forge-std used by this repository.
interface IVmExpectCallWithGas {
    function expectCall(
        address callee,
        uint256 msgValue,
        uint64 gas,
        bytes calldata data
    ) external;
}

interface ILSP8RevokableTestToken is
    ILSP8IdentifiableDigitalAsset,
    ILSP8Revokable
{
    function mint(
        address to,
        bytes32 tokenId,
        bool force,
        bytes memory data
    ) external;
}

/// @dev Tests that `revoke` succeeds whatever the token owner does when notified in its `universalReceiver(...)` function.
/// Run against both the constructor and initializer (proxy) variants.
abstract contract LSP8RevokableSenderNotificationTestBase is Test {
    event Transfer(
        address operator,
        address indexed from,
        address indexed to,
        bytes32 indexed tokenId,
        bool force,
        bytes data
    );

    event TokenRevoked(
        address indexed revoker,
        address indexed from,
        address indexed to,
        bytes32 tokenId,
        bytes data
    );

    address owner = address(this);
    address recipient = vm.addr(201);
    address operator = vm.addr(202);

    bytes32 constant TOKEN_ID = bytes32(uint256(1));

    ILSP8RevokableTestToken token;
    UniversalReceiverTester holder;

    function _deployToken() internal virtual returns (ILSP8RevokableTestToken);

    function setUp() public {
        token = _deployToken();
        holder = new UniversalReceiverTester(_TYPEID_LSP8_TOKENSSENDER);

        // the holder accepts the token when minted to it (force = false requires LSP1 support)
        token.mint(address(holder), TOKEN_ID, false, "");

        // the holder authorizes an operator, that must be cleared on revocation
        holder.execute(
            address(token),
            abi.encodeCall(
                ILSP8IdentifiableDigitalAsset.authorizeOperator,
                (operator, TOKEN_ID, "")
            )
        );
    }

    function _assertRevoked() internal {
        assertEq(token.tokenOwnerOf(TOKEN_ID), owner);
        assertEq(token.balanceOf(address(holder)), 0);
        assertEq(token.balanceOf(owner), 1);
        assertEq(token.getOperatorsOf(TOKEN_ID).length, 0);
        assertEq(token.totalSupply(), 1);
    }

    function test_RevokeNotifiesHolder() public {
        token.revoke(address(holder), owner, TOKEN_ID, "hello");

        _assertRevoked();
        assertEq(holder.senderNotificationsReceived(), 1);
        assertEq(
            holder.lastSenderNotificationDataHash(),
            keccak256(
                abi.encode(
                    owner,
                    address(holder),
                    owner,
                    TOKEN_ID,
                    bytes("hello")
                )
            )
        );
    }

    function test_RevokeSucceedsWhenHolderReverts() public {
        holder.setBehaviour(UniversalReceiverTester.Behaviour.Revert);

        vm.expectEmit(true, true, true, true, address(token));
        emit TokenRevoked(owner, address(holder), owner, TOKEN_ID, "");
        vm.expectEmit(true, true, true, true, address(token));
        emit Transfer(owner, address(holder), owner, TOKEN_ID, true, "");

        token.revoke(address(holder), owner, TOKEN_ID, "");

        _assertRevoked();
        assertEq(holder.senderNotificationsReceived(), 0);
    }

    function test_RevokeSucceedsWhenHolderReturnsLargeData() public {
        holder.setBehaviour(UniversalReceiverTester.Behaviour.ReturnLargeData);

        // Check that, within the gas limit, the holder really returns its large data
        // (and does not just run out of gas), so that this test covers the returned data case.
        (bool success, bytes memory returnedData) = address(holder).call{
            gas: _NOTIFY_TOKEN_SENDER_NO_REVERT_GAS_LIMIT
        }(
            abi.encodeCall(
                UniversalReceiverTester.universalReceiver,
                (_TYPEID_LSP8_TOKENSSENDER, "")
            )
        );
        assertTrue(success);
        assertEq(returnedData.length, holder.LARGE_RETURN_DATA_SIZE());

        token.revoke(address(holder), owner, TOKEN_ID, "");
        _assertRevoked();
    }

    function test_RevokeSucceedsWhenHolderReturnsInvalidData() public {
        holder.setBehaviour(
            UniversalReceiverTester.Behaviour.ReturnInvalidData
        );
        token.revoke(address(holder), owner, TOKEN_ID, "");
        _assertRevoked();
    }

    function test_RevokeForwardsExactlyTheGasLimitToTheHolder() public {
        holder.setBehaviour(UniversalReceiverTester.Behaviour.UseAllGas);

        IVmExpectCallWithGas(address(vm)).expectCall(
            address(holder),
            0,
            uint64(_NOTIFY_TOKEN_SENDER_NO_REVERT_GAS_LIMIT),
            abi.encodeWithSelector(
                UniversalReceiverTester.universalReceiver.selector,
                _TYPEID_LSP8_TOKENSSENDER
            )
        );
        token.revoke(address(holder), owner, TOKEN_ID, "");

        _assertRevoked();
    }

    /// @dev Compares the gas used by `revoke` when the holder uses all the gas it receives,
    /// with the gas used when the holder reverts immediately. The difference is the gas used by the holder,
    /// and must not exceed the gas limit. Relative, so it does not depend on the Foundry version.
    function test_RevokeGasUsageIsCappedWhenHolderUsesAllGas() public {
        uint256 gasWhenHolderReverts = _measureRevokeGas(
            UniversalReceiverTester.Behaviour.Revert
        );
        uint256 gasWhenHolderUsesAllGas = _measureRevokeGas(
            UniversalReceiverTester.Behaviour.UseAllGas
        );

        assertLe(
            gasWhenHolderUsesAllGas - gasWhenHolderReverts,
            _NOTIFY_TOKEN_SENDER_NO_REVERT_GAS_LIMIT
        );
    }

    /// @dev Revoke from a new token and holder, so that each measurement starts from the same state.
    function _measureRevokeGas(
        UniversalReceiverTester.Behaviour behaviour
    ) internal returns (uint256 gasUsed) {
        ILSP8RevokableTestToken freshToken = _deployToken();
        UniversalReceiverTester freshHolder = new UniversalReceiverTester(
            _TYPEID_LSP8_TOKENSSENDER
        );
        freshToken.mint(address(freshHolder), TOKEN_ID, false, "");
        freshHolder.execute(
            address(freshToken),
            abi.encodeCall(
                ILSP8IdentifiableDigitalAsset.authorizeOperator,
                (operator, TOKEN_ID, "")
            )
        );
        freshHolder.setBehaviour(behaviour);

        uint256 gasBefore = gasleft();
        freshToken.revoke(address(freshHolder), owner, TOKEN_ID, "");
        gasUsed = gasBefore - gasleft();
    }

    function test_RevokeRevertsWhenNotEnoughGasToForwardFullGasLimit() public {
        holder.setBehaviour(UniversalReceiverTester.Behaviour.UseAllGas);

        vm.expectRevert(
            abi.encodeWithSelector(
                LSP1NotEnoughGasForNotification.selector,
                _NOTIFY_TOKEN_SENDER_NO_REVERT_GAS_LIMIT
            )
        );
        token.revoke{gas: _NOTIFY_TOKEN_SENDER_NO_REVERT_GAS_LIMIT}(
            address(holder),
            owner,
            TOKEN_ID,
            ""
        );
    }

    /// @dev Regular transfers are unchanged: if the sender reverts in its `universalReceiver(...)`, the transfer reverts.
    function test_TransferStillRevertsWhenSenderReverts() public {
        holder.setBehaviour(UniversalReceiverTester.Behaviour.Revert);

        vm.expectRevert(
            UniversalReceiverTester.UniversalReceiverTesterReverted.selector
        );
        holder.execute(
            address(token),
            abi.encodeCall(
                ILSP8IdentifiableDigitalAsset.transfer,
                (address(holder), recipient, TOKEN_ID, true, "")
            )
        );

        assertEq(token.tokenOwnerOf(TOKEN_ID), address(holder));
        assertEq(token.getOperatorsOf(TOKEN_ID).length, 1);
    }

    function testFuzz_RevokeSucceedsForAnyHolderBehaviour(
        uint8 rawBehaviour
    ) public {
        UniversalReceiverTester.Behaviour behaviour = UniversalReceiverTester
            .Behaviour(
                bound(
                    rawBehaviour,
                    0,
                    uint8(type(UniversalReceiverTester.Behaviour).max)
                )
            );
        holder.setBehaviour(behaviour);

        token.revoke(address(holder), owner, TOKEN_ID, "");

        _assertRevoked();
    }
}

contract LSP8RevokableSenderNotificationTest is
    LSP8RevokableSenderNotificationTestBase
{
    function _deployToken()
        internal
        override
        returns (ILSP8RevokableTestToken)
    {
        return
            ILSP8RevokableTestToken(
                address(
                    new MockLSP8Revokable(
                        "Revokable NFT",
                        "RNFT",
                        owner,
                        _LSP4_TOKEN_TYPE_NFT,
                        _LSP8_TOKENID_FORMAT_NUMBER,
                        true
                    )
                )
            );
    }
}

contract LSP8RevokableInitSenderNotificationTest is
    LSP8RevokableSenderNotificationTestBase
{
    function _deployToken()
        internal
        override
        returns (ILSP8RevokableTestToken)
    {
        MockLSP8RevokableInit implementation = new MockLSP8RevokableInit();
        ERC1967Proxy proxy = new ERC1967Proxy(
            address(implementation),
            abi.encodeCall(MockLSP8RevokableInit.initialize, (owner, true))
        );
        return ILSP8RevokableTestToken(address(proxy));
    }
}
