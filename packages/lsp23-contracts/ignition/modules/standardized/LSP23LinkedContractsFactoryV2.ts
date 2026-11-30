import { createRequire } from 'node:module';
import { buildModule } from '@nomicfoundation/hardhat-ignition/modules';
import { concat } from 'ethers';

/**
 * Nick's Factory address - deterministic deployment proxy
 * @see https://github.com/Arachnid/deterministic-deployment-proxy
 */
const NICK_FACTORY_ADDRESS = '0x4e59b44847b379578588920cA78FbF26c0B4956C';

/**
 * Standardized address, salt and creation bytecode of LSP23LinkedContractsFactoryV2.
 * They are read from `deployments/contracts.json`, so this module holds no copy of the bytecode.
 */
const { LSP23LinkedContractsFactoryV2: LSP23_V2 } = createRequire(import.meta.url)(
  '../../../../../deployments/contracts.json',
);

/**
 * Standardized Ignition module for deploying LSP23LinkedContractsFactoryV2 via Nick's Factory
 *
 * This module deploys the LSP23 Linked Contracts Factory V2 to the standardized address
 * using Nick's Factory (deterministic deployment proxy).
 *
 * ## Standardized Deployment Info
 * - **Target Address**: `0x2302222D55e2087a5e092E57e1D35Ed24C4123E3`
 * - **Salt**: `0x00000000000000000000000000000000000000000000000000000000038e431c`
 * - **Nick's Factory**: `0x4e59b44847b379578588920cA78FbF26c0B4956C`
 *
 * ## Prerequisites
 * Nick's Factory must be deployed on the target network.
 *
 * @see https://github.com/lukso-network/lsp-smart-contracts/blob/main/packages/lsp23-contracts/README.md#deploy-the-factory-on-a-new-chain
 *
 * @example
 * ```bash
 * npx hardhat ignition deploy ignition/modules/standardized/LSP23LinkedContractsFactoryV2.ts
 * ```
 */
const LSP23LinkedContractsFactoryV2StandardizedModule = buildModule(
  'LSP23LinkedContractsFactoryV2Standardized',
  (m) => {
    // Concatenate salt + bytecode for Nick's Factory deployment
    const deploymentData = concat([LSP23_V2.salt, LSP23_V2.creationBytecode]);

    // Deploy via Nick's Factory using m.send
    const contractDeployer = m.getAccount(0);
    const deployment = m.send('DeployLSP23V2', NICK_FACTORY_ADDRESS, 0n, deploymentData, {
      from: contractDeployer,
    });

    // Reference the deployed contract at the known standardized address
    const lsp23FactoryV2 = m.contractAt('LSP23LinkedContractsFactoryV2', LSP23_V2.address, {
      after: [deployment],
    });

    return { lsp23FactoryV2 };
  },
);

export default LSP23LinkedContractsFactoryV2StandardizedModule;
