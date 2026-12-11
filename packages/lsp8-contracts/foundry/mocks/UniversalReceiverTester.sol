// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.27;

import {_INTERFACEID_LSP1} from "@lukso/lsp1-contracts/contracts/LSP1Constants.sol";

/// @dev Test token holder that supports LSP1. It always accepts receiving tokens.
/// When notified as a token sender (`senderTypeId`), it responds according to the configured `behaviour`.
/// Used to test that `revoke` succeeds whatever the holder does in its `universalReceiver(...)` function.
contract UniversalReceiverTester {
    enum Behaviour {
        Accept, // accept all notifications
        Revert, // revert with a custom error
        ReturnLargeData, // return 64 KiB of data (~14k gas of memory, well within the gas limit given on `revoke`)
        UseAllGas, // use all the gas it receives
        ReturnInvalidData // return data that cannot be ABI-decoded as `bytes`
    }

    error UniversalReceiverTesterReverted();

    uint256 public constant LARGE_RETURN_DATA_SIZE = 65536;

    bytes32 public immutable senderTypeId;
    Behaviour public behaviour;

    uint256 public senderNotificationsReceived;
    bytes32 public lastSenderNotificationDataHash;

    constructor(bytes32 senderTypeId_) {
        senderTypeId = senderTypeId_;
    }

    function setBehaviour(Behaviour behaviour_) external {
        behaviour = behaviour_;
    }

    /// @dev Call any function on `target` from this contract (e.g. to transfer its own tokens).
    function execute(
        address target,
        bytes calldata data
    ) external returns (bytes memory) {
        (bool success, bytes memory result) = target.call(data);
        if (!success) {
            // solhint-disable-next-line no-inline-assembly
            assembly {
                revert(add(result, 32), mload(result))
            }
        }
        return result;
    }

    function supportsInterface(
        bytes4 interfaceId
    ) external pure returns (bool) {
        return interfaceId == _INTERFACEID_LSP1 || interfaceId == 0x01ffc9a7;
    }

    function universalReceiver(
        bytes32 typeId,
        bytes calldata data
    ) external payable returns (bytes memory) {
        if (typeId != senderTypeId) return "";

        Behaviour currentBehaviour = behaviour;

        if (currentBehaviour == Behaviour.Revert) {
            revert UniversalReceiverTesterReverted();
        }

        if (currentBehaviour == Behaviour.ReturnLargeData) {
            // solhint-disable-next-line no-inline-assembly
            assembly {
                return(0, 65536) // LARGE_RETURN_DATA_SIZE
            }
        }

        if (currentBehaviour == Behaviour.UseAllGas) {
            // solhint-disable-next-line no-empty-blocks
            while (true) {}
        }

        if (currentBehaviour == Behaviour.ReturnInvalidData) {
            // the `bytes` offset points outside the returned data, so ABI-decoding it fails
            // solhint-disable-next-line no-inline-assembly
            assembly {
                mstore(0, 0xffffffff)
                return(0, 32)
            }
        }

        senderNotificationsReceived++;
        lastSenderNotificationDataHash = keccak256(data);
        return "";
    }
}
