// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.27;

// modules
import {OwnableUpgradeable} from "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol";
import {LSP8IdentifiableDigitalAssetInitAbstract} from "../../LSP8IdentifiableDigitalAssetInitAbstract.sol";
import {AccessControlExtendedInitAbstract} from "../AccessControlExtended/AccessControlExtendedInitAbstract.sol";

// interfaces
import {ILSP8Revokable} from "./ILSP8Revokable.sol";

// libraries
import {EnumerableSet} from "@openzeppelin/contracts/utils/structs/EnumerableSet.sol";
import {LSP1Utils} from "@lukso/lsp1-contracts/contracts/LSP1Utils.sol";

// constants
import {_TYPEID_LSP8_TOKENSSENDER} from "../../LSP8Constants.sol";
import {_NOTIFY_TOKEN_SENDER_NO_REVERT_GAS_LIMIT} from "./LSP8RevokableConstants.sol";

// errors
import {AccessControlUnauthorizedAccount} from "../AccessControlExtended/AccessControlExtendedErrors.sol";
import {LSP8RevokableFeatureDisabled} from "./LSP8RevokableErrors.sol";
import {
    LSP8NotTokenOwner,
    LSP8CannotSendToAddressZero,
    LSP8TokenOwnerChanged
} from "../../LSP8Errors.sol";

/// @title LSP8RevokableInitAbstract
/// @dev Abstract contract implementing revokable functionality for LSP8 tokens (initializer version).
/// Allows addresses with the `REVOKER_ROLE` to revoke NFTs from any holder
/// back to the contract owner or any other address that also has revoke rights.
///
/// This version is for proxy deployments using the initializer pattern.
///
/// Use cases include:
/// - Memberships: Revoke membership NFTs when they expire or are terminated
/// - Role badges: Remove role badge NFTs from community members
/// - Compliance: Freeze or reverse NFTs for regulatory requirements
/// - Ticketing: Reclaim tickets or access NFTs when conditions are no longer met
abstract contract LSP8RevokableInitAbstract is
    ILSP8Revokable,
    LSP8IdentifiableDigitalAssetInitAbstract,
    AccessControlExtendedInitAbstract
{
    using EnumerableSet for EnumerableSet.Bytes32Set;

    bool internal _isRevokable;

    /// @dev keccak256("REVOKER_ROLE")
    bytes32 public constant REVOKER_ROLE =
        0xce3f34913921da558f105cefb578d87278debbbd073a8d552b5de0d168deee30;

    /// @notice Initializes the LSP8Revokable contract with base token params.
    /// @dev Initializes the LSP8IdentifiableDigitalAsset base contract.
    /// @param name_ The name of the token.
    /// @param symbol_ The symbol of the token.
    /// @param initialOwner_ The owner of the contract (implicitly a revoker).
    /// @param lsp4TokenType_ The token type (see LSP4).
    /// @param lsp8TokenIdFormat_ The format of tokenIds (= NFTs) that this contract will create.
    /// @param isRevokable_ Whether token revocation is enabled.
    function __LSP8Revokable_init(
        string memory name_,
        string memory symbol_,
        address initialOwner_,
        uint256 lsp4TokenType_,
        uint256 lsp8TokenIdFormat_,
        bool isRevokable_
    ) internal virtual onlyInitializing {
        LSP8IdentifiableDigitalAssetInitAbstract._initialize(
            name_,
            symbol_,
            initialOwner_,
            lsp4TokenType_,
            lsp8TokenIdFormat_
        );
        __AccessControlExtended_init();
        __LSP8Revokable_init_unchained(isRevokable_);
    }

    /// @notice Unchained initializer for LSP8Revokable.
    function __LSP8Revokable_init_unchained(
        bool isRevokable_
    ) internal virtual onlyInitializing {
        _isRevokable = isRevokable_;

        if (isRevokable_) {
            _grantRole(REVOKER_ROLE, owner());
        }
    }

    /// @inheritdoc ILSP8Revokable
    function isRevokable() public view virtual override returns (bool) {
        return _isRevokable;
    }

    /// @inheritdoc ILSP8Revokable
    /// @custom:warning Once this function is called, any address holding the `REVOKER_ROLE` will be inoperable.
    /// @custom:info The list of addresses holding the `REVOKER_ROLE` remains populated after the revokable feature is switched off.
    function disableRevokable() public virtual override onlyOwner {
        require(isRevokable(), LSP8RevokableFeatureDisabled());
        _isRevokable = false;
        emit RevokableStatusChanged({enabled: false});
    }

    /// @inheritdoc ILSP8Revokable
    /// @custom:warning If `from` is a contract that supports LSP1, this function requires about 818,000 gas to be left when `from` is notified
    /// (`_NOTIFY_TOKEN_SENDER_NO_REVERT_GAS_LIMIT * 64 / 63 + 5,000`, with a limit of 800,000 gas), otherwise it reverts with {LSP1NotEnoughGasForNotification}.
    /// Wallets that estimate gas include this automatically. Contracts that call `revoke` with a fixed amount of gas must account for it.
    function revoke(
        address from,
        address to,
        bytes32 tokenId,
        bytes memory data
    ) public virtual override onlyRole(REVOKER_ROLE) {
        require(isRevokable(), LSP8RevokableFeatureDisabled());
        require(
            to == owner() || hasRole(REVOKER_ROLE, to),
            AccessControlUnauthorizedAccount(to, REVOKER_ROLE)
        );

        emit TokenRevoked({
            revoker: msg.sender,
            from: from,
            to: to,
            tokenId: tokenId,
            data: data
        });

        // We assume revokers are trusted when specifying revocation destinations.
        // Therefore, we bypass LSP1 receiver checks.
        //
        // The holder `from` is still notified, but cannot block the revocation by reverting
        // in its `universalReceiver(...)` function.
        _transferNoSenderRevert({
            from: from,
            to: to,
            tokenId: tokenId,
            force: true,
            data: data
        });
    }

    /**
     * @dev Transfer the `tokenId` from `from` to `to` exactly like {_transfer}, except that `from` cannot make the transfer fail
     * from its `universalReceiver(...)` function. Used by {revoke} so that a holder cannot block the revocation of its token.
     *
     * Compared to {_transfer}:
     * - Same: all the checks, the {_beforeTokenTransfer} and {_afterTokenTransfer} hooks, the state changes and the {Transfer} event.
     * - Same: the recipient `to` is notified with {_notifyTokenReceiver}. If `to` reverts, the transfer reverts.
     * - Different: the sender `from` is notified with {_notifyTokenSenderNoRevert}. If `from` reverts, runs out of gas
     *   or returns invalid data, the transfer still succeeds.
     *
     * @param from The address the `tokenId` are transferred from.
     * @param to The address the `tokenId` are transferred to.
     * @param tokenId The unique identifier of the token to transfer.
     * @param force When `false`, `to` must be a contract that supports LSP1. When `true`, `to` can be any address.
     * @param data Additional data included in the {Transfer} event and in the LSP1 notifications sent to `from` and `to`.
     *
     * @custom:warning This function duplicates the logic of {_transfer} instead of calling it.
     * - A contract that overrides {_transfer} must apply the same changes here, otherwise they will not run on {revoke}.
     *   To customise both functions at once, override the {_beforeTokenTransfer} and {_afterTokenTransfer} hooks instead.
     * - Any change made to {_transfer} in the base contract must also be made here.
     */
    function _transferNoSenderRevert(
        address from,
        address to,
        bytes32 tokenId,
        bool force,
        bytes memory data
    ) internal virtual {
        address tokenOwner = tokenOwnerOf(tokenId);
        require(
            from == tokenOwner,
            LSP8NotTokenOwner(tokenOwner, tokenId, from)
        );

        require(to != address(0), LSP8CannotSendToAddressZero());

        _beforeTokenTransfer(from, to, tokenId, force, data);

        // Check that `tokenId`'s owner was not changed inside the `_beforeTokenTransfer` hook
        address currentTokenOwner = tokenOwnerOf(tokenId);
        require(
            currentTokenOwner == tokenOwner,
            LSP8TokenOwnerChanged(tokenId, tokenOwner, currentTokenOwner)
        );

        _clearOperators(from, tokenId);

        _ownedTokens[from].remove(tokenId);
        _ownedTokens[to].add(tokenId);
        _tokenOwners[tokenId] = to;

        emit Transfer(msg.sender, from, to, tokenId, force, data);

        _afterTokenTransfer(from, to, tokenId, force, data);

        bytes memory lsp1Data = abi.encode(msg.sender, from, to, tokenId, data);

        _notifyTokenSenderNoRevert(from, lsp1Data);
        _notifyTokenReceiver(to, force, lsp1Data);
    }

    /**
     * @dev Notify the token sender `from` through its `universalReceiver(...)` function, like {_notifyTokenSender},
     * but without reverting if `from` reverts, runs out of gas or returns invalid data.
     *
     * The `universalReceiver(...)` function of `from` receives `_NOTIFY_TOKEN_SENDER_NO_REVERT_GAS_LIMIT` gas.
     * It cannot use more, so the caller always keeps enough gas to finish the transaction.
     * See {LSP1Utils.tryNotifyUniversalReceiver} for details.
     *
     * If `from` is an EOA or a contract that does not support LSP1, no notification is sent.
     *
     * @param from The address to notify, through its `universalReceiver(...)` function.
     * @param lsp1Data The data sent to the `universalReceiver(...)` function of `from`.
     *
     * @custom:warning Reverts with `LSP1NotEnoughGasForNotification` if the transaction does not have enough gas left
     * to forward the full `_NOTIFY_TOKEN_SENDER_NO_REVERT_GAS_LIMIT` to `from`. Send the transaction again with more gas.
     */
    function _notifyTokenSenderNoRevert(
        address from,
        bytes memory lsp1Data
    ) internal virtual {
        LSP1Utils.tryNotifyUniversalReceiver(
            from,
            _TYPEID_LSP8_TOKENSSENDER,
            lsp1Data,
            _NOTIFY_TOKEN_SENDER_NO_REVERT_GAS_LIMIT
        );
    }

    function supportsInterface(
        bytes4 interfaceId
    )
        public
        view
        virtual
        override(
            AccessControlExtendedInitAbstract,
            LSP8IdentifiableDigitalAssetInitAbstract
        )
        returns (bool)
    {
        return
            AccessControlExtendedInitAbstract.supportsInterface(interfaceId) ||
            LSP8IdentifiableDigitalAssetInitAbstract.supportsInterface(
                interfaceId
            );
    }

    /// @dev Overridden function to ensure previous revokers do not persist after contract ownership has been transferred.
    /// The only exception is if the old contract owner had the `REVOKER_ROLE`. This role will be given to the new owner.
    ///
    /// @custom:warning This function clears the entire `REVOKER_ROLE` member set.
    /// - Gas cost scales linearly with the number of addresses with the `REVOKER_ROLE`.
    /// - If the number of addresses with the `REVOKER_ROLE` is large, it might consume a lot of gas,
    /// leading the transaction to approach or exceed the block gas limit and fail.
    /// Consider revoking addresses with the `REVOKER_ROLE` in batches in separate transactions to mitigate this.
    function _transferOwnership(
        address newOwner
    )
        internal
        virtual
        override(AccessControlExtendedInitAbstract, OwnableUpgradeable)
    {
        // restore default admin hierarchy so a previously-installed custom admin
        // cannot grant REVOKER_ROLE to new accounts post-transfer
        _setRoleAdmin(REVOKER_ROLE, DEFAULT_ADMIN_ROLE);

        // Transfer all roles from old owner to new owner first (including the `REVOKER_ROLE`)
        // before clearing the list of revokers.
        super._transferOwnership(newOwner);

        address[] memory revokers = getRoleMembers(REVOKER_ROLE);

        // Exclude the new owner from the list of revokers to delete.
        for (uint256 ii = 0; ii < revokers.length; ++ii) {
            address revoker = revokers[ii];
            if (revoker == newOwner) continue;
            _revokeRole(REVOKER_ROLE, revoker);
        }
    }

    /**
     * @dev This empty reserved space is put in place to allow future versions to add new
     * variables without shifting down storage in the inheritance chain.
     * See https://docs.openzeppelin.com/contracts/4.x/upgradeable#storage_gaps
     *
     * @custom:info The size of the `__gap` array is calculated so that the amount of storage used by the contract
     * always adds up to the same number (in this case 50 storage slots).
     */
    uint256[49] private __gap;
}
