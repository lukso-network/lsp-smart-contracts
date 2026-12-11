// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.11;

// libraries
import {
    ERC165Checker
} from "@openzeppelin/contracts/utils/introspection/ERC165Checker.sol";
import {LSP2Utils} from "@lukso/lsp2-contracts/contracts/LSP2Utils.sol";

// constants
import {ILSP1UniversalReceiver as ILSP1} from "./ILSP1UniversalReceiver.sol";

// constants
import {
    _INTERFACEID_LSP1,
    _LSP1_UNIVERSAL_RECEIVER_DELEGATE_KEY,
    _LSP1_UNIVERSAL_RECEIVER_DELEGATE_PREFIX
} from "./LSP1Constants.sol";

/**
 * @dev Reverts when the transaction does not have enough gas left for {LSP1Utils.tryNotifyUniversalReceiver}
 * to forward `forwardedGas` to the `universalReceiver(...)` function of the contract being notified.
 *
 * To fix it, send the transaction again with a higher gas limit.
 *
 * @param forwardedGas The amount of gas that must be forwarded in full to the `universalReceiver(...)` function.
 */
error LSP1NotEnoughGasForNotification(uint256 forwardedGas);

/**
 * @dev Extra gas that {LSP1Utils.tryNotifyUniversalReceiver} requires on top of the forwarded gas,
 * to pay for the `CALL` opcode itself and the instructions around it.
 */
uint256 constant _TRY_NOTIFY_CALL_OVERHEAD = 5_000;

/**
 * @title LSP1 Utility library.
 * @author Jean Cavallera <CJ42>, Yamen Merhi <YamenMerhi>, Daniel Afteni <B00ste>
 * @dev LSP1Utils is a library of utility functions that can be used to notify the `universalReceiver` function of a contract
 * that implements LSP1 and retrieve information related to LSP1 `typeId`.
 * Based on LSP1 Universal Receiver standard.
 */
library LSP1Utils {
    using ERC165Checker for address;

    /**
     * @dev Notify a contract at `lsp1Implementation` address by calling its `universalReceiver` function if this contract
     * supports the LSP1 interface.
     *
     * @param lsp1Implementation The address of the contract to notify.
     * @param typeId A `bytes32` typeId.
     * @param data Any optional data to send to the `universalReceiver` function to the `lsp1Implementation` address.
     */
    function notifyUniversalReceiver(
        address lsp1Implementation,
        bytes32 typeId,
        bytes memory data
    ) internal {
        if (
            lsp1Implementation.supportsERC165InterfaceUnchecked(
                _INTERFACEID_LSP1
            )
        ) {
            ILSP1(lsp1Implementation).universalReceiver(typeId, data);
        }
    }

    /**
     * @notice Notify `lsp1Implementation` via its `universalReceiver(...)` function, without reverting if this call fails.
     *
     * @dev Use this function instead of {notifyUniversalReceiver} when the contract being notified must not be able
     * to stop the current transaction (for instance, a token holder whose tokens are being revoked).
     *
     * Behaves as follows:
     * 1. If `lsp1Implementation` does not support the LSP1 interface (EOA, or contract without LSP1), no call is made
     *    and the function returns `false`.
     * 2. Otherwise, it calls `universalReceiver(typeId, data)` on `lsp1Implementation` with exactly `forwardedGas` gas.
     * 3. If this call reverts, runs out of gas or returns invalid data, the function returns `false` instead of reverting.
     *    It returns `true` if the call succeeded.
     *
     * @param lsp1Implementation The address of the contract to notify.
     * @param typeId The LSP1 `typeId` describing the notification (e.g. `_TYPEID_LSP7_TOKENSSENDER`).
     * @param data The data sent to the `universalReceiver(...)` function of `lsp1Implementation`.
     * @param forwardedGas The amount of gas given to the `universalReceiver(...)` call. The notified contract
     * cannot consume more than this amount, so the caller always keeps enough gas to complete its transaction.
     *
     * @return success `true` if `lsp1Implementation` supports LSP1 and its `universalReceiver(...)` function executed
     * successfully, `false` otherwise.
     *
     * @custom:info A low-level `call` is used instead of a `try/catch` statement for two reasons:
     * - `try/catch` ABI-decodes the `bytes` returned by `universalReceiver(...)`. If this data is invalid,
     *   the decoding error happens in the caller, is not caught by the `catch` clause, and reverts the transaction.
     * - The returned data is not copied into memory. A notified contract returning a very large amount of data
     *   therefore cannot make the caller spend all its gas on memory expansion.
     *
     * @custom:warning Reverts with {LSP1NotEnoughGasForNotification} if the transaction does not have enough gas left
     * to forward the full `forwardedGas`. Because of EIP-150, a call can receive at most 63/64 of the gas left.
     * Without this check, a transaction sent with slightly too little gas would still succeed, but the notification
     * would silently run out of gas. Gas estimation tools (`eth_estimateGas`) would then return such a gas amount.
     */
    function tryNotifyUniversalReceiver(
        address lsp1Implementation,
        bytes32 typeId,
        bytes memory data,
        uint256 forwardedGas
    ) internal returns (bool success) {
        if (
            !lsp1Implementation.supportsERC165InterfaceUnchecked(
                _INTERFACEID_LSP1
            )
        ) {
            return false;
        }

        bytes memory payload = abi.encodeCall(
            ILSP1.universalReceiver,
            (typeId, data)
        );

        // EIP-150: a call can receive at most 63/64 of the gas left.
        // Make sure the full `forwardedGas` can be given to `lsp1Implementation`.
        if (gasleft() < (forwardedGas * 64) / 63 + _TRY_NOTIFY_CALL_OVERHEAD) {
            revert LSP1NotEnoughGasForNotification(forwardedGas);
        }

        // solhint-disable-next-line no-inline-assembly
        /// @solidity memory-safe-assembly
        assembly {
            // `retOffset` and `retSize` are set to 0, so no returned data is copied into memory
            success := call(
                forwardedGas,
                lsp1Implementation,
                0,
                add(payload, 0x20),
                mload(payload),
                0,
                0
            )
        }
    }

    /**
     * @notice Retrieving the value stored under the ERC725Y data key `LSP1UniversalReceiverDelegate`.
     *
     * @dev Query internally the ERC725Y storage of a `ERC725Y` smart contract to retrieve
     * the value set under the `LSP1UniversalReceiverDelegate` data key.
     *
     * @param erc725YStorage A reference to the ERC725Y storage mapping of the contract.
     * @return The bytes value stored under the `LSP1UniversalReceiverDelegate` data key.
     */
    function getLSP1DelegateValue(
        mapping(bytes32 => bytes) storage erc725YStorage
    ) internal view returns (bytes memory) {
        return erc725YStorage[_LSP1_UNIVERSAL_RECEIVER_DELEGATE_KEY];
    }

    /**
     * @notice Retrieving the value stored under the ERC725Y data key `LSP1UniversalReceiverDelegate:<type-id>` for a specific `typeId`.
     *
     * @dev Query internally the ERC725Y storage of a `ERC725Y` smart contract to retrieve
     * the value set under the `LSP1UniversalReceiverDelegate:<bytes32>` data key for a specific LSP1 `typeId`.
     *
     * @param erc725YStorage A reference to the ERC725Y storage mapping of the contract.
     * @param typeId A bytes32 LSP1 `typeId`;
     * @return The bytes value stored under the `LSP1UniversalReceiverDelegate:<bytes32>` data key.
     */
    function getLSP1DelegateValueForTypeId(
        mapping(bytes32 => bytes) storage erc725YStorage,
        bytes32 typeId
    ) internal view returns (bytes memory) {
        bytes32 lsp1TypeIdDataKey = LSP2Utils.generateMappingKey(
            _LSP1_UNIVERSAL_RECEIVER_DELEGATE_PREFIX,
            bytes20(typeId)
        );
        return erc725YStorage[lsp1TypeIdDataKey];
    }
}
