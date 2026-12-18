import type { HardhatUserConfig } from 'hardhat/config';
import hardhatToolboxMochaEthers from '@nomicfoundation/hardhat-toolbox-mocha-ethers';
import hardhatPackager from '../../config/hardhat-packager-v3/dist/index.js';
import natspecDocsPlugin from '../../config/hardhat-natspec-docs/dist/index.js';

const config: HardhatUserConfig = {
  plugins: [hardhatToolboxMochaEthers, hardhatPackager, natspecDocsPlugin],
  natspecDocs: {
    outputDir: 'docs',
    include: ['contracts/**/*'],
    exclude: ['contracts/Mocks/**/*', 'contracts/mock/**/*', 'contracts/foundry_artifacts/**/*'],
    runOnCompile: false,
  },
  packager: {
    contracts: [
      // Include relevant contracts to be included in package
    ],
  },
  solidity: {
    version: '0.8.17',
    settings: {
      optimizer: {
        enabled: true,
        /**
         * Optimize for how many times you intend to run the code.
         * Lower values will optimize more for initial deployment cost, higher
         * values will optimize more for high-frequency usage.
         * @see https://docs.soliditylang.org/en/v0.8.6/internals/optimizer.html#opcode-based-optimizer-module
         */
        runs: 1000,
      },
      outputSelection: {
        '*': {
          '*': ['storageLayout', 'devdoc', 'userdoc'],
        },
      },
    },
  },
};

export default config;
