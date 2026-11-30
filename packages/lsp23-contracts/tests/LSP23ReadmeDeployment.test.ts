import { readFileSync } from 'node:fs';
import { expect } from 'chai';
import { Transaction, getAddress, getCreate2Address, keccak256, parseEther } from 'ethers';
import { network } from 'hardhat';

// The README contains copy-paste deployment commands with long hex data.
// These tests keep that data identical to the repository sources and replay the steps.

const NICK_FACTORY_ADDRESS = '0x4e59b44847b379578588920cA78FbF26c0B4956C';
const NICK_FACTORY_RUNTIME_HASH =
  '0x2fa86add0aed31f33a762c9d88e807c475bd51d0f52bd0955754b2608f7e4989';

const read = (path: string) => readFileSync(new URL(path, import.meta.url), 'utf8');
const readme = read('../README.md');
const manifest = JSON.parse(read('../../../deployments/contracts.json'));
const nickFactoryScript = read('../../../deployments/deploy-nick-factory.sh');

function match(regex: RegExp) {
  const result = readme.match(regex);
  expect(result, `README does not match ${regex}`).to.not.equal(null);
  return result as RegExpMatchArray;
}

// Values as written in the README.
const nickRuntime = match(/If it prints `(0x[0-9a-f]+)`, the Nick factory exists/)[1];
const keylessDeployer = match(/cast send (0x[0-9a-fA-F]{40}) --value 0\.01ether /)[1];
const nickRawTx = match(/cast publish --rpc-url "\$RPC_URL" (0x[0-9a-f]+)/)[1];
const factories = (['V2', 'V1'] as const).map((version, index) => ({
  version,
  address: match(new RegExp(`It deploys ${version} at \`(0x[0-9a-fA-F]{40})\``))[1],
  data: [
    ...readme.matchAll(
      new RegExp(`cast send ${NICK_FACTORY_ADDRESS} [^\\n]*\\\\\\n\\s*(0x[0-9a-f]+)`, 'g'),
    ),
  ][index][1],
  runtimeHash: match(new RegExp(`# ${version}: must print (0x[0-9a-f]{64})`))[1],
  checkedAddress: match(
    new RegExp(
      `# ${version}: must print 0x[0-9a-f]{64}\\ncast keccak "\\$\\(cast code (0x[0-9a-fA-F]{40}) `,
    ),
  )[1],
}));

describe('LSP23 README deployment steps', function () {
  const manifestEntries = {
    V2: manifest.LSP23LinkedContractsFactoryV2,
    V1: manifest.LSP23LinkedContractsFactory,
  };

  it('contains only three long hex strings: the Nick transaction, the V2 data and the V1 data', function () {
    expect(readme.match(/0x[0-9a-fA-F]{200,}/g)).to.deep.equal([
      nickRawTx,
      factories[0].data,
      factories[1].data,
    ]);
  });

  it('uses the Nick factory transaction from deployments/deploy-nick-factory.sh', function () {
    expect(nickRawTx).to.equal(nickFactoryScript.match(/^RAW_TX=(0x[0-9a-f]+)$/m)?.[1]);
    expect(keylessDeployer).to.equal(
      nickFactoryScript.match(/^FACTORY_DEPLOYMENT_SIGNER_ADDRESS=(0x[0-9a-f]+)$/m)?.[1],
    );

    const transaction = Transaction.from(nickRawTx);
    expect(transaction.from).to.equal(getAddress(keylessDeployer));
    expect(transaction.nonce).to.equal(0);
    // Signed before EIP-155, so it has no chain ID.
    expect(transaction.chainId).to.equal(0n);
    // The keyless deployer needs exactly gas limit x gas price: 100,000 x 100 gwei.
    expect(transaction.gasLimit).to.equal(100_000n);
    expect(transaction.gasPrice).to.equal(100_000_000_000n);
    expect(transaction.gasLimit * (transaction.gasPrice as bigint)).to.equal(parseEther('0.01'));
    expect(keccak256(nickRuntime)).to.equal(NICK_FACTORY_RUNTIME_HASH);
  });

  for (const factory of factories) {
    it(`uses the ${factory.version} salt, creation bytecode, address and runtime from deployments/contracts.json`, function () {
      const entry = manifestEntries[factory.version];

      expect(factory.data).to.equal(entry.salt + entry.creationBytecode.slice(2));
      expect(factory.address).to.equal(entry.address);
      expect(factory.checkedAddress).to.equal(entry.address);
      expect(factory.runtimeHash).to.equal(keccak256(entry.bytecode));
      expect(
        getCreate2Address(
          NICK_FACTORY_ADDRESS,
          factory.data.slice(0, 66),
          keccak256('0x' + factory.data.slice(66)),
        ),
      ).to.equal(factory.address);
    });
  }

  it('deploys the Nick factory and both LSP23 factories on a new chain', async function () {
    const { ethers, networkHelpers } = await network.connect();
    const [account] = await ethers.getSigners();
    // Start from a chain without the Nick factory.
    await networkHelpers.setCode(NICK_FACTORY_ADDRESS, '0x');

    // Step 0: fund the keyless deployer and broadcast the pre-signed transaction.
    await (
      await account.sendTransaction({ to: keylessDeployer, value: parseEther('0.01') })
    ).wait();
    await (await ethers.provider.broadcastTransaction(nickRawTx)).wait();
    expect(await ethers.provider.getCode(NICK_FACTORY_ADDRESS)).to.equal(nickRuntime);

    // Steps 1 and 2: send the deployment data and check the runtime code hash.
    for (const factory of factories) {
      expect(await ethers.provider.getCode(factory.address)).to.equal('0x');
      await (
        await account.sendTransaction({ to: NICK_FACTORY_ADDRESS, data: factory.data })
      ).wait();
      expect(keccak256(await ethers.provider.getCode(factory.address))).to.equal(
        factory.runtimeHash,
      );
    }
  });
});
