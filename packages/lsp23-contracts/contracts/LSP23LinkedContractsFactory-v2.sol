// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.4;

import {LSP23LinkedContractsFactory} from "./LSP23LinkedContractsFactory.sol";

/**
 * @dev Includes the primary initialization calldata in the salt used to predict
 * and deploy ERC1167 proxies. The secondary proxy salt derives from the primary
 * proxy address, so both addresses commit to the primary initialization calldata.
 */
contract LSP23LinkedContractsFactoryV2 is LSP23LinkedContractsFactory {
    function _generatePrimaryContractProxySalt(
        PrimaryContractDeploymentInit calldata primaryContractDeploymentInit,
        SecondaryContractDeploymentInit calldata secondaryContractDeploymentInit,
        address postDeploymentModule,
        bytes calldata postDeploymentModuleCalldata
    )
        internal
        pure
        override
        returns (bytes32 primaryContractProxyGeneratedSalt)
    {
        primaryContractProxyGeneratedSalt = keccak256(
            abi.encode(
                primaryContractDeploymentInit.salt,
                primaryContractDeploymentInit.initializationCalldata,
                secondaryContractDeploymentInit.implementationContract,
                secondaryContractDeploymentInit.initializationCalldata,
                secondaryContractDeploymentInit.addPrimaryContractAddress,
                secondaryContractDeploymentInit.extraInitializationParams,
                postDeploymentModule,
                postDeploymentModuleCalldata
            )
        );
    }
}
