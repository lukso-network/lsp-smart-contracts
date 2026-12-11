// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.27;

// foundry
import {Test} from "forge-std/Test.sol";

// interfaces
import {ILSP7DigitalAsset} from "../contracts/ILSP7DigitalAsset.sol";
import {ILSP7Revokable} from "../contracts/extensions/LSP7Revokable/ILSP7Revokable.sol";

// proxy
import {ERC1967Proxy} from "@openzeppelin/contracts/proxy/ERC1967/ERC1967Proxy.sol";

// mocks
import {MockLSP7Revokable} from "./LSP7Revokable.t.sol";
import {MockLSP7RevokableInit} from "./LSP7RevokableInit.t.sol";
import {UniversalReceiverTester} from "./mocks/UniversalReceiverTester.sol";

// errors
import {LSP1NotEnoughGasForNotification} from "@lukso/lsp1-contracts/contracts/LSP1Utils.sol";

// constants
import {_LSP4_TOKEN_TYPE_TOKEN} from "@lukso/lsp4-contracts/contracts/LSP4Constants.sol";
import {_TYPEID_LSP7_TOKENSSENDER} from "../contracts/LSP7Constants.sol";
import {_NOTIFY_TOKEN_SENDER_NO_REVERT_GAS_LIMIT} from "../contracts/extensions/LSP7Revokable/LSP7RevokableConstants.sol";

/// @dev Cheatcode not declared in the version of forge-std used by this repository.
interface IVmExpectCallWithGas {
    function expectCall(
        address callee,
        uint256 msgValue,
        uint64 gas,
        bytes calldata data
    ) external;
}

interface ILSP7RevokableTestToken is ILSP7DigitalAsset, ILSP7Revokable {
    function mint(
        address to,
        uint256 amount,
        bool force,
        bytes memory data
    ) external;
}

/// @dev Tests that `revoke` succeeds whatever the token holder does when notified in its `universalReceiver(...)` function.
/// Run against both the constructor and initializer (proxy) variants.
abstract contract LSP7RevokableSenderNotificationTestBase is Test {
    event Transfer(
        address indexed operator,
        address indexed from,
        address indexed to,
        uint256 amount,
        bool force,
        bytes data
    );

    event TokenRevoked(
        address indexed revoker,
        address indexed from,
        address indexed to,
        uint256 amount,
        bytes data
    );

    address owner = address(this);
    address recipient = vm.addr(201);

    uint256 constant MINTED = 1_000;
    uint256 constant REVOKED = 400;

    ILSP7RevokableTestToken token;
    UniversalReceiverTester holder;

    function _deployToken() internal virtual returns (ILSP7RevokableTestToken);

    function setUp() public {
        token = _deployToken();
        holder = new UniversalReceiverTester(_TYPEID_LSP7_TOKENSSENDER);

        // the holder accepts the tokens when minted to it (force = false requires LSP1 support)
        token.mint(address(holder), MINTED, false, "");
    }

    function _assertRevoked() internal {
        assertEq(token.balanceOf(address(holder)), MINTED - REVOKED);
        assertEq(token.balanceOf(owner), REVOKED);
        assertEq(token.totalSupply(), MINTED);
    }

    function test_RevokeNotifiesHolder() public {
        token.revoke(address(holder), owner, REVOKED, "hello");

        _assertRevoked();
        assertEq(holder.senderNotificationsReceived(), 1);
        assertEq(
            holder.lastSenderNotificationDataHash(),
            keccak256(
                abi.encode(
                    owner,
                    address(holder),
                    owner,
                    REVOKED,
                    bytes("hello")
                )
            )
        );
    }

    function test_RevokeSucceedsWhenHolderReverts() public {
        holder.setBehaviour(UniversalReceiverTester.Behaviour.Revert);

        vm.expectEmit(true, true, true, true, address(token));
        emit TokenRevoked(owner, address(holder), owner, REVOKED, "");
        vm.expectEmit(true, true, true, true, address(token));
        emit Transfer(owner, address(holder), owner, REVOKED, true, "");

        token.revoke(address(holder), owner, REVOKED, "");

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
                (_TYPEID_LSP7_TOKENSSENDER, "")
            )
        );
        assertTrue(success);
        assertEq(returnedData.length, holder.LARGE_RETURN_DATA_SIZE());

        token.revoke(address(holder), owner, REVOKED, "");
        _assertRevoked();
    }

    function test_RevokeSucceedsWhenHolderReturnsInvalidData() public {
        holder.setBehaviour(
            UniversalReceiverTester.Behaviour.ReturnInvalidData
        );
        token.revoke(address(holder), owner, REVOKED, "");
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
                _TYPEID_LSP7_TOKENSSENDER
            )
        );
        token.revoke(address(holder), owner, REVOKED, "");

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
        ILSP7RevokableTestToken freshToken = _deployToken();
        UniversalReceiverTester freshHolder = new UniversalReceiverTester(
            _TYPEID_LSP7_TOKENSSENDER
        );
        freshToken.mint(address(freshHolder), MINTED, false, "");
        freshHolder.setBehaviour(behaviour);

        uint256 gasBefore = gasleft();
        freshToken.revoke(address(freshHolder), owner, REVOKED, "");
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
            REVOKED,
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
                ILSP7DigitalAsset.transfer,
                (address(holder), recipient, REVOKED, true, "")
            )
        );

        assertEq(token.balanceOf(address(holder)), MINTED);
    }

    function testFuzz_RevokeSucceedsForAnyHolderBehaviour(
        uint8 rawBehaviour,
        uint256 amount
    ) public {
        UniversalReceiverTester.Behaviour behaviour = UniversalReceiverTester
            .Behaviour(
                bound(
                    rawBehaviour,
                    0,
                    uint8(type(UniversalReceiverTester.Behaviour).max)
                )
            );
        amount = bound(amount, 0, MINTED);
        holder.setBehaviour(behaviour);

        token.revoke(address(holder), owner, amount, "");

        assertEq(token.balanceOf(address(holder)), MINTED - amount);
        assertEq(token.balanceOf(owner), amount);
    }
}

contract LSP7RevokableSenderNotificationTest is
    LSP7RevokableSenderNotificationTestBase
{
    function _deployToken()
        internal
        override
        returns (ILSP7RevokableTestToken)
    {
        return
            ILSP7RevokableTestToken(
                address(
                    new MockLSP7Revokable(
                        "Revokable Token",
                        "RT",
                        owner,
                        _LSP4_TOKEN_TYPE_TOKEN,
                        false,
                        true
                    )
                )
            );
    }
}

contract LSP7RevokableInitSenderNotificationTest is
    LSP7RevokableSenderNotificationTestBase
{
    function _deployToken()
        internal
        override
        returns (ILSP7RevokableTestToken)
    {
        MockLSP7RevokableInit implementation = new MockLSP7RevokableInit();
        ERC1967Proxy proxy = new ERC1967Proxy(
            address(implementation),
            abi.encodeCall(MockLSP7RevokableInit.initialize, (owner, true))
        );
        return ILSP7RevokableTestToken(address(proxy));
    }
}
