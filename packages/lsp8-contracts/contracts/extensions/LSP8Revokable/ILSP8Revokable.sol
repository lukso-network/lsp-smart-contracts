// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.27;

/// @title ILSP8Revokable
/// @dev Interface for LSP8 tokens that can be revoked by addresses holding `REVOKER_ROLE`.
/// This extension allows authorized revokers to reclaim NFTs from any holder back to the
/// contract owner or another authorized revoker.
interface ILSP8Revokable {
    /// @dev Emitted when revokable status is changed.
    event RevokableStatusChanged(bool indexed enabled);

    /// @dev Emitted when a token is revoked from a holder.
    event TokenRevoked(
        address indexed revoker,
        address indexed from,
        address indexed to,
        bytes32 tokenId,
        bytes data
    );

    /// @notice Returns whether the feature to revoke tokens from users is enabled or not.
    function isRevokable() external view returns (bool);

    /// @notice Disables token revocation permanently.
    /// @dev Can only be called by the contract owner. Prevents further calls to revoke after invocation.
    function disableRevokable() external;

    /// @notice Revokes `tokenId` from a holder and transfers it to `to`.
    /// @dev Can only be called by an address holding `REVOKER_ROLE`.
    /// The destination must be either the contract owner or an address holding `REVOKER_ROLE`.
    /// The original token holder will be notified via LSP1 universalReceiver.
    /// This notification is best-effort: if the holder reverts (or runs out of the gas allocated to it), the revocation still succeeds.
    /// @custom:warning When notifying the holder, implementations should forward a fixed amount of gas to its `universalReceiver(...)`
    /// function, and check before the call that enough gas is left to forward this full amount.
    /// Forwarding all the remaining gas instead is not recommended: a call can use up to 63/64 of the remaining gas (EIP-150),
    /// so the holder could use almost all of it and leave too little gas to finish the revocation.
    /// @param from The address to revoke the token from.
    /// @param to The address receiving the revoked token.
    /// @param tokenId The tokenId to revoke.
    /// @param data Additional data to include in the transfer notification.
    function revoke(
        address from,
        address to,
        bytes32 tokenId,
        bytes memory data
    ) external;
}
