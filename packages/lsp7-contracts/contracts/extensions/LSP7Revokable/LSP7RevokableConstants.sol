// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.4;

/**
 * @dev Amount of gas given to the `universalReceiver(...)` function of the token holder when it is notified
 * that its tokens are revoked (see `_notifyTokenSenderNoRevert(...)`).
 *
 * The holder cannot use more gas than this amount, and a revert from it is ignored. This ensures that
 * a holder can never make {revoke} fail.
 *
 * How this value was chosen: a Universal Profile using the default LSP1 Universal Receiver Delegate uses about 157,000 gas
 * when it is notified for the last time for an asset, because it then removes this asset from its `LSP5ReceivedAssets[]`
 * list (see `RevokeNotificationGas.t.sol`). The value below adds about 60% on top of this amount.
 */
uint256 constant _NOTIFY_TOKEN_SENDER_NO_REVERT_GAS_LIMIT = 250_000;
