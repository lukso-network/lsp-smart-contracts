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
 * list (see `RevokeNotificationGas.t.sol`). The value below is about 3 times this amount, to leave room for holders
 * that do more work when notified (for instance a Universal Profile with an extra LSP1 delegate) and for future gas repricing.
 *
 * Because the holder is guaranteed this full amount, {revoke} reverts if less than about 513,000 gas
 * (`500,000 * 64 / 63 + 5,000`) is left when the holder is notified.
 */
uint256 constant _NOTIFY_TOKEN_SENDER_NO_REVERT_GAS_LIMIT = 500_000;
