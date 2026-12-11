// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.27;

/// @title ILSP7Revokable
/// @dev Interface for LSP7 tokens that can be revoked by addresses holding `REVOKER_ROLE`.
/// This extension allows authorized revokers to reclaim tokens from any holder back to the
/// contract owner or another authorized revoker.
interface ILSP7Revokable {
    /// @dev Emitted when revokable status is changed.
    event RevokableStatusChanged(bool indexed enabled);

    /// @dev Emitted when tokens are revoked from a holder.
    event TokenRevoked(
        address indexed revoker,
        address indexed from,
        address indexed to,
        uint256 amount,
        bytes data
    );

    /// @notice Returns whether the feature to revoke tokens from users is enabled or not.
    function isRevokable() external view returns (bool);

    /// @notice Disables token revocation permanently.
    /// @dev Can only be called by the contract owner. Prevents further calls to revoke after invocation.
    function disableRevokable() external;

    /// @notice Revokes tokens from a holder and transfers them to `to`.
    /// @dev Can only be called by an address holding `REVOKER_ROLE`.
    /// The destination must be either the contract owner or an address holding `REVOKER_ROLE`.
    /// The original token holder will be notified via LSP1 universalReceiver.
    /// This notification is best-effort: if the holder reverts (or runs out of the gas allocated to it), the revocation still succeeds.
    /// @custom:warning When notifying the holder, implementations should forward a fixed amount of gas to its `universalReceiver(...)`
    /// function, and check before the call that enough gas is left to forward this full amount.
    /// Forwarding all the remaining gas instead is not recommended: a call can use up to 63/64 of the remaining gas (EIP-150),
    /// so the holder could use almost all of it and leave too little gas to finish the revocation.
    /// @param from The address to revoke tokens from.
    /// @param to The address receiving the revoked tokens.
    /// @param amount The amount of tokens to revoke.
    /// @param data Additional data to include in the transfer notification.
    function revoke(
        address from,
        address to,
        uint256 amount,
        bytes memory data
    ) external;
}
