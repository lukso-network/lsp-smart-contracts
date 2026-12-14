// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.27;

import {UniversalProfileTestsHelper} from "./GasTests/UniversalProfileTestsHelper.sol";

import {LSP0ERC725Account} from "@lukso/lsp0-contracts/contracts/LSP0ERC725Account.sol";
import {LSP1UniversalReceiverDelegateUP} from "@lukso/lsp1delegate-contracts/contracts/LSP1UniversalReceiverDelegateUP.sol";
import {LSP6KeyManager} from "@lukso/lsp6-contracts/contracts/LSP6KeyManager.sol";

import {LSP7DigitalAsset} from "@lukso/lsp7-contracts/contracts/LSP7DigitalAsset.sol";
import {LSP7RevokableAbstract} from "@lukso/lsp7-contracts/contracts/extensions/LSP7Revokable/LSP7RevokableAbstract.sol";
import {LSP8IdentifiableDigitalAsset} from "@lukso/lsp8-contracts/contracts/LSP8IdentifiableDigitalAsset.sol";
import {LSP8RevokableAbstract} from "@lukso/lsp8-contracts/contracts/extensions/LSP8Revokable/LSP8RevokableAbstract.sol";

import {
    _PERMISSION_SUPER_CALL,
    _PERMISSION_SUPER_TRANSFERVALUE
} from "@lukso/lsp6-contracts/contracts/LSP6Constants.sol";
import {_LSP5_RECEIVED_ASSETS_ARRAY_KEY} from "@lukso/lsp5-contracts/contracts/LSP5Constants.sol";
import {
    _LSP4_TOKEN_TYPE_TOKEN,
    _LSP4_TOKEN_TYPE_NFT
} from "@lukso/lsp4-contracts/contracts/LSP4Constants.sol";
import {_LSP8_TOKENID_FORMAT_NUMBER} from "@lukso/lsp8-contracts/contracts/LSP8Constants.sol";

contract RevokableLSP7 is LSP7RevokableAbstract {
    constructor(
        address owner_
    )
        LSP7DigitalAsset("Token", "TKN", owner_, _LSP4_TOKEN_TYPE_TOKEN, false)
        LSP7RevokableAbstract(true)
    {}

    function mint(address to, uint256 amount) external {
        _mint(to, amount, false, "");
    }
}

contract RevokableLSP8 is LSP8RevokableAbstract {
    constructor(
        address owner_
    )
        LSP8IdentifiableDigitalAsset(
            "NFT",
            "NFT",
            owner_,
            _LSP4_TOKEN_TYPE_NFT,
            _LSP8_TOKENID_FORMAT_NUMBER
        )
        LSP8RevokableAbstract(true)
    {}

    function mint(address to, bytes32 tokenId) external {
        _mint(to, tokenId, false, "");
    }
}

/// @dev Checks that the gas allocated to the sender notification on `revoke` (`_NOTIFY_TOKEN_SENDER_NO_REVERT_GAS_LIMIT`)
/// is enough for a Universal Profile with the default LSP1 Universal Receiver Delegate to clean up its
/// `LSP5ReceivedAssets[]` list (most expensive path: removing an asset from the middle of the list).
contract RevokeNotificationGasTest is UniversalProfileTestsHelper {
    address upOwner = vm.addr(1);
    address tokenOwner = address(this);

    LSP0ERC725Account universalProfile;

    RevokableLSP7 lsp7;
    RevokableLSP8 lsp8;

    function setUp() public {
        universalProfile = new LSP0ERC725Account(upOwner);
        LSP6KeyManager keyManager = new LSP6KeyManager(
            address(universalProfile)
        );

        setURDToUPAndGivePermissions(
            universalProfile,
            upOwner,
            address(new LSP1UniversalReceiverDelegateUP())
        );

        bytes32[] memory ownerPermissions = new bytes32[](2);
        ownerPermissions[0] = _PERMISSION_SUPER_CALL;
        ownerPermissions[1] = _PERMISSION_SUPER_TRANSFERVALUE;
        givePermissionsToController(
            universalProfile,
            upOwner,
            upOwner,
            ownerPermissions
        );
        transferOwnership(universalProfile, upOwner, address(keyManager));

        lsp7 = new RevokableLSP7(tokenOwner);
        lsp8 = new RevokableLSP8(tokenOwner);

        // the revoked assets are registered first, so that removing them from
        // `LSP5ReceivedAssets[]` requires swapping with the last element
        lsp7.mint(address(universalProfile), 100);
        lsp8.mint(address(universalProfile), bytes32(uint256(1)));

        for (uint256 ii = 0; ii < 3; ++ii) {
            new RevokableLSP7(tokenOwner).mint(address(universalProfile), 1);
        }

        assertEq(_receivedAssetsCount(), 5);
    }

    function _receivedAssetsCount() internal view returns (uint128) {
        return
            uint128(
                bytes16(
                    universalProfile.getData(_LSP5_RECEIVED_ASSETS_ARRAY_KEY)
                )
            );
    }

    function test_FullLSP7RevokeFromUniversalProfileCleansUpLSP5ReceivedAssets()
        public
    {
        lsp7.revoke(address(universalProfile), tokenOwner, 100, "");

        assertEq(lsp7.balanceOf(address(universalProfile)), 0);
        assertEq(_receivedAssetsCount(), 4);
    }

    function test_LSP8RevokeFromUniversalProfileCleansUpLSP5ReceivedAssets()
        public
    {
        lsp8.revoke(
            address(universalProfile),
            tokenOwner,
            bytes32(uint256(1)),
            ""
        );

        assertEq(lsp8.balanceOf(address(universalProfile)), 0);
        assertEq(_receivedAssetsCount(), 4);
    }
}
