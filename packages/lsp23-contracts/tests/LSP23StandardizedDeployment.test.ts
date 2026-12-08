import { readFileSync } from 'node:fs';
import { expect } from 'chai';
import { AbiCoder, getCreate2Address, keccak256 } from 'ethers';
import { network } from 'hardhat';
import LSP23AllStandardizedModule from '../ignition/modules/standardized/all.js';
import { LSP23LinkedContractsFactoryV2__factory } from '../types/ethers-contracts/index.js';

const NICK_FACTORY_ADDRESS = '0x4e59b44847b379578588920cA78FbF26c0B4956C';
const NICK_FACTORY_RUNTIME =
  '0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe03601600081602082378035828234f58015156039578182fd5b8082525050506014600cf3';

const V2_ADDRESS = '0x2302222D55e2087a5e092E57e1D35Ed24C4123E3';
const V2_SALT = '0x00000000000000000000000000000000000000000000000000000000038e431c';
const V2_CREATION_BYTECODE_HASH =
  '0xfd5d841231d4014102874b4cd762dac27c1705e91fa2fc4c2c020bfaa6b4c250';

const V1_ADDRESS = '0x2300000A84D25dF63081feAa37ba6b62C4c89a30';
const V1_SALT = '0x12a6712f113536d8b01d99f72ce168c7e1090124db54cd16f03c20000022178c';
const V1_CREATION_BYTECODE_HASH =
  '0x7c7301c5457d5e19f7265f85ed3392fa698ac3aaccb1534888ac249b15e76d35';

const manifest = JSON.parse(
  readFileSync(new URL('../../../deployments/contracts.json', import.meta.url), 'utf8'),
);
const frozenV2 = manifest.LSP23LinkedContractsFactoryV2;
const frozenV1 = manifest.LSP23LinkedContractsFactory;

function stripSolcMetadata(bytecode: string) {
  // The last 2 bytes are the length of the CBOR metadata that precedes them.
  const metadataLength = parseInt(bytecode.slice(-4), 16) + 2;
  expect(metadataLength * 2).to.be.lessThan(bytecode.length - 2);
  return bytecode.slice(0, -metadataLength * 2);
}

function erc1167CreationCode(implementation: string) {
  return (
    '0x3d602d80600a3d3981f3363d3d373d3d3d363d73' +
    implementation.slice(2).toLowerCase() +
    '5af43d82803e903d91602b57fd5bf3'
  );
}

describe('LSP23 standardized deployment', function () {
  it('deploys the frozen V2 creation bytecode at 0x2302222… through the Nick factory', function () {
    expect(keccak256(frozenV2.creationBytecode)).to.equal(V2_CREATION_BYTECODE_HASH);
    expect(frozenV2.salt).to.equal(V2_SALT);
    expect(getCreate2Address(NICK_FACTORY_ADDRESS, V2_SALT, V2_CREATION_BYTECODE_HASH)).to.equal(
      V2_ADDRESS,
    );
    expect(frozenV2.address).to.equal(V2_ADDRESS);
  });

  it('keeps the V1 creation bytecode that deployed V1 at 0x2300000…', function () {
    expect(keccak256(frozenV1.creationBytecode)).to.equal(V1_CREATION_BYTECODE_HASH);
    expect(frozenV1.salt).to.equal(V1_SALT);
    expect(getCreate2Address(NICK_FACTORY_ADDRESS, V1_SALT, V1_CREATION_BYTECODE_HASH)).to.equal(
      V1_ADDRESS,
    );
    expect(frozenV1.address).to.equal(V1_ADDRESS);
  });

  it('builds the same V2 executable code in this package as the frozen bytecode', async function () {
    // `hardhat test --coverage` compiles instrumented bytecode, which cannot match the frozen one.
    if (process.env.HARDHAT_COVERAGE === 'true') this.skip();

    // Only the metadata differs: it hashes the source paths and the compiler settings.
    // Use the generated typechain factory: CI runs `build:package` before the tests,
    // which leaves only the packaged artifacts on disk.
    expect(stripSolcMetadata(LSP23LinkedContractsFactoryV2__factory.bytecode)).to.equal(
      stripSolcMetadata(frozenV2.creationBytecode),
    );
    const { ethers } = await network.connect();
    const [deployer] = await ethers.getSigners();
    const compiled = await new LSP23LinkedContractsFactoryV2__factory(deployer).deploy();
    expect(stripSolcMetadata(await ethers.provider.getCode(await compiled.getAddress()))).to.equal(
      stripSolcMetadata(frozenV2.bytecode),
    );
  });

  it('deploys every contract of the standardized Ignition module at its address', async function () {
    const { ethers, ignition, networkHelpers } = await network.connect();
    await networkHelpers.setCode(NICK_FACTORY_ADDRESS, NICK_FACTORY_RUNTIME);

    const deployed = await ignition.deploy(LSP23AllStandardizedModule);

    for (const [contract, entry] of [
      [deployed.lsp23Factory, manifest.LSP23LinkedContractsFactory],
      [deployed.lsp23FactoryV2, manifest.LSP23LinkedContractsFactoryV2],
      [deployed.upInitPostDeploymentModule, manifest.UniversalProfileInitPostDeploymentModule],
      [deployed.upPostDeploymentModule, manifest.UniversalProfilePostDeploymentModule],
    ] as const) {
      expect(await contract.getAddress()).to.equal(entry.address);
      expect(await ethers.provider.getCode(entry.address)).to.equal(entry.bytecode);
    }
  });

  it('pins the V2 primary proxy salt and both proxy addresses for fixed inputs', async function () {
    // Golden vector for SDKs and relayers. The expected values were computed
    // independently with `cast abi-encode`, `cast keccak` and `cast create2`.
    const primary = {
      salt: '0x2300000000000000000000000000000000000000000000000000000000000000',
      fundingAmount: 1n,
      implementationContract: '0x1111111111111111111111111111111111111111',
      initializationCalldata:
        '0xc4d66de80000000000000000000000003333333333333333333333333333333333333333',
    };
    const secondary = {
      fundingAmount: 2n,
      implementationContract: '0x2222222222222222222222222222222222222222',
      initializationCalldata: '0xc4d66de8',
      addPrimaryContractAddress: true,
      extraInitializationParams: '0x1234',
    };
    const postDeploymentModule = '0x4444444444444444444444444444444444444444';
    const postDeploymentModuleCalldata = '0xabcdef';

    const expectedPrimaryProxySalt =
      '0x12bc3e0d766cdc00af48779676e8aad8403a6053dab33087d2199dcac41e57fc';
    const expectedPrimaryProxy = '0x620dA8fDee6392646009667A33df59Ef7a65E124';
    const expectedSecondaryProxy = '0x7d7B4a7b49E9fb939a5ABBFcf9Ec92feAa52a2F3';

    // V2 adds the primary initialization calldata as the second field of the V1 salt preimage.
    const primaryProxySalt = keccak256(
      AbiCoder.defaultAbiCoder().encode(
        ['bytes32', 'bytes', 'address', 'bytes', 'bool', 'bytes', 'address', 'bytes'],
        [
          primary.salt,
          primary.initializationCalldata,
          secondary.implementationContract,
          secondary.initializationCalldata,
          secondary.addPrimaryContractAddress,
          secondary.extraInitializationParams,
          postDeploymentModule,
          postDeploymentModuleCalldata,
        ],
      ),
    );
    expect(primaryProxySalt).to.equal(expectedPrimaryProxySalt);

    // The factory deploys both ERC1167 proxies with CREATE2. The secondary proxy
    // salt is the hash of the primary proxy address.
    expect(
      getCreate2Address(
        V2_ADDRESS,
        expectedPrimaryProxySalt,
        keccak256(erc1167CreationCode(primary.implementationContract)),
      ),
    ).to.equal(expectedPrimaryProxy);
    expect(
      getCreate2Address(
        V2_ADDRESS,
        keccak256(expectedPrimaryProxy),
        keccak256(erc1167CreationCode(secondary.implementationContract)),
      ),
    ).to.equal(expectedSecondaryProxy);

    // The frozen V2 runtime code predicts the same addresses.
    const { ethers, networkHelpers } = await network.connect();
    await networkHelpers.setCode(V2_ADDRESS, frozenV2.bytecode);
    const factory = LSP23LinkedContractsFactoryV2__factory.connect(V2_ADDRESS, ethers.provider);
    expect(
      await factory.computeERC1167Addresses(
        primary,
        secondary,
        postDeploymentModule,
        postDeploymentModuleCalldata,
      ),
    ).to.deep.equal([expectedPrimaryProxy, expectedSecondaryProxy]);
  });
});
