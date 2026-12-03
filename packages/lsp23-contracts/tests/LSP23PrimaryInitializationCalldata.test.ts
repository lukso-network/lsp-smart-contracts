import { expect } from 'chai';
import { network } from 'hardhat';
import { LSP6KeyManagerInit__factory } from '../../lsp6-contracts/types/ethers-contracts/index.js';
import { UniversalProfileInit__factory } from '../../universalprofile-contracts/types/ethers-contracts/index.js';
import {
  LSP23LinkedContractsFactory__factory,
  LSP23LinkedContractsFactoryV2__factory,
} from '../types/ethers-contracts/index.js';
import { type FactoryVersion, deployImplementationContracts } from './helpers.js';

describe('LSP23LinkedContractsFactoryV2', function () {
  async function setup(version: FactoryVersion) {
    const { ethers } = await network.connect();
    const [firstOwner, secondOwner] = await ethers.getSigners();
    const {
      LSP23LinkedContractsFactory: factory,
      universalProfileInit,
      keyManagerInit,
    } = await deployImplementationContracts(ethers, version);
    const primary = {
      salt: ethers.ZeroHash,
      fundingAmount: 0,
      implementationContract: await universalProfileInit.getAddress(),
      initializationCalldata: universalProfileInit.interface.encodeFunctionData('initialize', [
        firstOwner.address,
      ]),
    };
    const otherPrimary = {
      ...primary,
      initializationCalldata: universalProfileInit.interface.encodeFunctionData('initialize', [
        secondOwner.address,
      ]),
    };
    const secondary = {
      fundingAmount: 0,
      implementationContract: await keyManagerInit.getAddress(),
      initializationCalldata: keyManagerInit.interface.getFunction('initialize').selector,
      addPrimaryContractAddress: true,
      extraInitializationParams: '0x',
    };
    const sharedArgs = [secondary, ethers.ZeroAddress, '0x'] as const;
    return { factory, primary, otherPrimary, sharedArgs, firstOwner, secondOwner };
  }

  it('preserves the complete V1 ABI', function () {
    expect(LSP23LinkedContractsFactoryV2__factory.abi).to.deep.equal(
      LSP23LinkedContractsFactory__factory.abi,
    );
  });

  it('deploys each V2 pair at its distinct predicted addresses', async function () {
    const {
      factory: v2,
      primary,
      otherPrimary,
      sharedArgs,
      firstOwner,
      secondOwner,
    } = await setup('V2');
    // Fresh local networks place both factories at the same CREATE address.
    const { factory: v1 } = await setup('V1');
    expect(await v2.getAddress()).to.equal(await v1.getAddress());
    const first = await v2.computeERC1167Addresses(primary, ...sharedArgs);
    const second = await v2.computeERC1167Addresses(otherPrimary, ...sharedArgs);
    expect(first[0]).not.to.equal(second[0]);
    expect(first[1]).not.to.equal(second[1]);
    const v1Pair = await v1.computeERC1167Addresses(primary, ...sharedArgs);
    expect(first[0]).not.to.equal(v1Pair[0]);
    expect(first[1]).not.to.equal(v1Pair[1]);

    for (const [input, [profile, keyManager], owner] of [
      [primary, first, firstOwner],
      [otherPrimary, second, secondOwner],
    ] as const) {
      await (await v2.deployERC1167Proxies(input, ...sharedArgs)).wait();
      expect(await UniversalProfileInit__factory.connect(profile, owner).owner()).to.equal(
        owner.address,
      );
      expect(
        await LSP6KeyManagerInit__factory.connect(keyManager, owner).getFunction('target')(),
      ).to.equal(profile);
    }
  });
});
