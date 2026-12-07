import { expect } from 'chai';
import { AbiCoder, id, parseEther, Signature, ZeroAddress } from 'ethers';
import { network } from 'hardhat';
import type { HardhatEthers, HardhatEthersSigner } from '@nomicfoundation/hardhat-ethers/types';
import type { NetworkHelpers } from '@nomicfoundation/hardhat-network-helpers/types';
import {
  type MyVotingToken,
  MyVotingToken__factory,
  type MyVotingTokenInit,
  MyVotingTokenInit__factory,
  type MyGovernor,
  MyGovernor__factory,
  type MockUniversalReceiver,
  MockUniversalReceiver__factory,
} from '../types/ethers-contracts/index.js';
import { LSP7_TYPE_IDS } from '../constants.js';

describe('Comprehensive Governor and Token Tests', () => {
  let ethers: HardhatEthers;
  let networkHelpers: NetworkHelpers;

  let token: MyVotingToken;
  let governor: MyGovernor;
  let owner: HardhatEthersSigner;
  let proposer: HardhatEthersSigner;
  let voter1: HardhatEthersSigner;
  let voter2: HardhatEthersSigner;
  let voter3: HardhatEthersSigner;
  let randomEOA: HardhatEthersSigner;

  const VOTING_DELAY = 7200; // 1 day in blocks
  const VOTING_PERIOD = 7200; // 1 day in blocks
  const PROPOSAL_THRESHOLD = parseEther('1'); // 1 full unit of token
  const QUORUM_FRACTION = 1; // 1%

  before(async () => {
    ({ ethers, networkHelpers } = await network.connect());
  });

  beforeEach(async () => {
    [owner, proposer, voter1, voter2, voter3, randomEOA] = await ethers.getSigners();

    token = await new MyVotingToken__factory(owner).deploy();
    governor = await new MyGovernor__factory(owner).deploy(token.target);

    // Mint initial tokens
    await token.mint(proposer.address, PROPOSAL_THRESHOLD * BigInt(2));
    await token.mint(voter1.address, parseEther('10'));
    await token.mint(voter2.address, parseEther('20'));
    await token.mint(voter3.address, parseEther('30'));
  });

  describe('Token and Governor Setup', () => {
    it('should have correct initial settings', async () => {
      expect(await governor.votingDelay()).to.equal(VOTING_DELAY);
      expect(await governor.votingPeriod()).to.equal(VOTING_PERIOD);
      expect(await governor.proposalThreshold()).to.equal(PROPOSAL_THRESHOLD);
      expect(await governor.token()).to.equal(token.target);
    });

    it('should have correct initial token distribution', async () => {
      expect(await token.balanceOf(proposer.address)).to.equal(PROPOSAL_THRESHOLD * BigInt(2));
      expect(await token.balanceOf(voter1.address)).to.equal(parseEther('10'));
      expect(await token.balanceOf(voter2.address)).to.equal(parseEther('20'));
      expect(await token.balanceOf(voter3.address)).to.equal(parseEther('30'));
    });

    it('should have zero initial voting power for all accounts', async () => {
      expect(await token.getVotes(proposer.address)).to.equal(0);
      expect(await token.getVotes(voter1.address)).to.equal(0);
      expect(await token.getVotes(voter2.address)).to.equal(0);
      expect(await token.getVotes(voter3.address)).to.equal(0);
    });
  });

  describe('Proposal Creation', () => {
    it('should fail to propose when balance is below threshold', async () => {
      await expect(
        governor.connect(voter1).propose([randomEOA.address], [0], ['0xaabbccdd'], 'Proposal #1'),
      ).to.be.revertedWith('Governor: proposer votes below proposal threshold');
    });

    it('should fail to propose when balance is sufficient but not delegated', async () => {
      await expect(
        governor.connect(proposer).propose([randomEOA.address], [0], ['0xaabbccdd'], 'Proposal #1'),
      ).to.be.revertedWith('Governor: proposer votes below proposal threshold');
    });

    it('should successfully propose after delegating', async () => {
      await token.connect(proposer).delegate(proposer.address);

      await expect(
        governor.connect(proposer).propose([randomEOA.address], [0], ['0xaabbccdd'], 'Proposal #1'),
      ).to.emit(governor, 'ProposalCreated');
    });

    it('should fail to propose with empty proposal', async () => {
      await token.connect(proposer).delegate(proposer.address);

      await expect(
        governor.connect(proposer).propose([], [], [], 'Empty Proposal'),
      ).to.be.revertedWith('Governor: empty proposal');
    });
  });

  describe('Voting Power and Delegation', () => {
    it('should correctly report voting power after delegation', async () => {
      await token.connect(voter1).delegate(voter1.address);
      expect(await token.getVotes(voter1.address)).to.equal(parseEther('10'));
    });

    it('should correctly transfer voting power when transferring tokens', async () => {
      await token.connect(voter1).delegate(voter1.address);
      await token
        .connect(voter1)
        .transfer(voter1.address, voter2.address, parseEther('5'), true, '0x');

      expect(await token.getVotes(voter1.address)).to.equal(parseEther('5'));
      expect(await token.balanceOf(voter2.address)).to.equal(parseEther('25'));
    });

    it('should correctly report delegates', async () => {
      await token.connect(voter1).delegate(voter2.address);
      expect(await token.delegates(voter1.address)).to.equal(voter2.address);
    });

    it('should allow changing delegates', async () => {
      await token.connect(voter1).delegate(voter2.address);
      await token.connect(voter1).delegate(voter3.address);
      expect(await token.delegates(voter1.address)).to.equal(voter3.address);
    });

    it('should update voting power when receiving tokens', async () => {
      await token.connect(voter1).delegate(voter1.address);
      await token
        .connect(voter2)
        .transfer(voter2.address, voter1.address, parseEther('5'), true, '0x');
      expect(await token.getVotes(voter1.address)).to.equal(parseEther('15'));
    });

    describe('Delegation Notifications', () => {
      let mockUniversalReceiver: MockUniversalReceiver;

      beforeEach(async () => {
        mockUniversalReceiver = await new MockUniversalReceiver__factory(owner).deploy();
      });

      it('should notify delegatee with correct data format', async () => {
        const expectedData = AbiCoder.defaultAbiCoder().encode(
          ['address', 'address', 'uint256'],
          [voter1.address, voter1.address, parseEther('10')],
        );

        await expect(token.connect(voter1).delegate(await mockUniversalReceiver.getAddress()))
          .to.emit(mockUniversalReceiver, 'UniversalReceiverCalled')
          .withArgs(
            token.target,
            LSP7_TYPE_IDS.LSP7Tokens_VotesDelegateeNotification,
            expectedData,
          );
      });

      it('should not notify delegatee when delegator has zero balance', async () => {
        const [zeroBalanceAccount] = await ethers.getSigners();

        await expect(token.connect(zeroBalanceAccount).delegate(voter2.address)).to.not.emit(
          mockUniversalReceiver,
          'UniversalReceiverCalled',
        );
      });

      it('should not notify address(0)', async () => {
        await expect(token.connect(voter1).delegate(ZeroAddress)).to.not.emit(
          mockUniversalReceiver,
          'UniversalReceiverCalled',
        );
      });
    });
  });

  describe('Voting Process and Proposal Lifecycle', () => {
    let proposalId: string;

    beforeEach(async () => {
      await token.connect(proposer).delegate(proposer.address);
      await token.connect(voter1).delegate(voter1.address);
      await token.connect(voter2).delegate(voter2.address);
      await token.connect(voter3).delegate(voter3.address);

      proposalId = await governor
        .connect(proposer)
        .propose.staticCall([randomEOA.address], [0], ['0xaabbccdd'], 'Proposal #1');

      await governor
        .connect(proposer)
        .propose([randomEOA.address], [0], ['0xaabbccdd'], 'Proposal #1');
    });

    it('should not allow voting before voting delay has passed', async () => {
      await expect(governor.connect(voter1).castVote(proposalId, 1)).to.be.revertedWith(
        'Governor: vote not currently active',
      );
    });

    it('should allow voting after voting delay has passed', async () => {
      await networkHelpers.mine(VOTING_DELAY + 1);
      await expect(governor.connect(voter1).castVote(proposalId, 1)).to.emit(governor, 'VoteCast');
    });

    it('should correctly count votes and update quorum', async () => {
      await networkHelpers.mine(VOTING_DELAY + 1);
      await governor.connect(voter1).castVote(proposalId, 1); // Yes vote
      await governor.connect(voter2).castVote(proposalId, 0); // No vote
      await governor.connect(voter3).castVote(proposalId, 2); // Abstain

      const proposal = await governor.proposalVotes(proposalId);
      expect(proposal.forVotes).to.equal(parseEther('10'));
      expect(proposal.againstVotes).to.equal(parseEther('20'));
      expect(proposal.abstainVotes).to.equal(parseEther('30'));
    });

    it('should not allow voting after voting period has ended', async () => {
      await networkHelpers.mine(VOTING_DELAY + VOTING_PERIOD + 1);
      await expect(governor.connect(voter1).castVote(proposalId, 1)).to.be.revertedWith(
        'Governor: vote not currently active',
      );
    });

    it('should correctly determine if quorum is reached', async () => {
      const totalSupply = await token.totalSupply();
      const quorumRequired = (totalSupply * BigInt(QUORUM_FRACTION)) / BigInt(100);

      await networkHelpers.mine(VOTING_DELAY + 1);
      await governor.connect(voter3).castVote(proposalId, 1); // This should meet quorum

      expect(await governor.quorum((await networkHelpers.time.latestBlock()) - 1)).to.be.lte(
        quorumRequired,
      );
    });

    it('should allow proposal execution only after voting period and timelock', async () => {
      await networkHelpers.mine(VOTING_DELAY + 1);
      await governor.connect(voter3).castVote(proposalId, 1); // Ensure quorum and pass

      await expect(
        governor.execute([randomEOA.address], [0], ['0xaabbccdd'], id('Proposal #1')),
      ).to.be.revertedWith('Governor: proposal not successful');

      await networkHelpers.mine(await governor.votingPeriod());

      await expect(
        governor.execute([randomEOA.address], [0], ['0xaabbccdd'], id('Proposal #1')),
      ).to.emit(governor, 'ProposalExecuted');
    });

    it('should not allow double voting', async () => {
      await networkHelpers.mine(VOTING_DELAY + 1);
      await governor.connect(voter1).castVote(proposalId, 1);
      await expect(governor.connect(voter1).castVote(proposalId, 1)).to.be.revertedWith(
        'GovernorVotingSimple: vote already cast',
      );
    });
  });

  describe('Advanced Voting Power Scenarios', () => {
    it('should correctly calculate voting power at past timepoints', async () => {
      await token.connect(voter1).delegate(voter1.address);
      await networkHelpers.mine(); // Mine a block to record the delegation

      const blockNumber1 = await ethers.provider.getBlockNumber();
      expect(await token.getPastVotes(voter1.address, blockNumber1 - 1)).to.equal(parseEther('10'));

      await token.mint(voter1.address, parseEther('10'));
      await networkHelpers.mine(); // Mine a block to record the mint

      const blockNumber2 = await ethers.provider.getBlockNumber();
      expect(await token.getPastVotes(voter1.address, blockNumber2 - 1)).to.equal(parseEther('20'));
    });

    it('should correctly report past total supply', async () => {
      const initialSupply = await token.totalSupply();
      const blockNumber1 = await ethers.provider.getBlockNumber();

      await token.mint(voter1.address, parseEther('100'));
      await networkHelpers.mine(); // Mine a block to record the mint

      const blockNumber2 = await ethers.provider.getBlockNumber();

      expect(await token.getPastTotalSupply(blockNumber1)).to.equal(initialSupply);
      expect(await token.getPastTotalSupply(blockNumber2 - 1)).to.equal(
        initialSupply + parseEther('100'),
      );
    });

    it('should not allow querying future timepoints', async () => {
      const currentBlock = await ethers.provider.getBlockNumber();
      const futureBlock = currentBlock + 1000;

      await expect(token.getPastVotes(voter1.address, futureBlock))
        .to.be.revertedWithCustomError(token, 'LSP7VotesFutureLookup')
        .withArgs(futureBlock);
      await expect(token.getPastTotalSupply(futureBlock))
        .to.be.revertedWithCustomError(token, 'LSP7VotesFutureLookup')
        .withArgs(futureBlock);
    });
  });

  const delegationTypes = {
    Delegation: [
      { name: 'delegatee', type: 'address' },
      { name: 'nonce', type: 'uint256' },
      { name: 'expiry', type: 'uint256' },
    ],
  };

  function registerDelegateBySigTests(
    label: string,
    deployToken: (signer: HardhatEthersSigner) => Promise<MyVotingToken | MyVotingTokenInit>,
  ) {
    describe(`delegateBySig (${label})`, () => {
      let votingToken: MyVotingToken | MyVotingTokenInit;

      beforeEach(async () => {
        votingToken = await deployToken(owner);
        await votingToken.mint(voter1.address, parseEther('10'));
      });

      async function signDelegation(delegatee: string, nonce: bigint, expiry: bigint) {
        const { chainId } = await ethers.provider.getNetwork();
        const signature = await voter1.signTypedData(
          {
            name: 'MyVotingToken',
            version: '1',
            chainId,
            verifyingContract: await votingToken.getAddress(),
          },
          delegationTypes,
          { delegatee, nonce, expiry },
        );
        return Signature.from(signature);
      }

      it('delegates the signer votes and consumes the nonce', async () => {
        const nonce = await votingToken.nonces(voter1.address);
        const expiry = BigInt((await networkHelpers.time.latest()) + 3600);
        const { v, r, s } = await signDelegation(voter2.address, nonce, expiry);

        await expect(votingToken.delegateBySig(voter2.address, nonce, expiry, v, r, s))
          .to.emit(votingToken, 'DelegateChanged')
          .withArgs(voter1.address, ZeroAddress, voter2.address);

        expect(await votingToken.delegates(voter1.address)).to.equal(voter2.address);
        expect(await votingToken.getVotes(voter2.address)).to.equal(parseEther('10'));
        expect(await votingToken.nonces(voter1.address)).to.equal(nonce + 1n);
      });

      it('reverts when the signature is expired and does not consume the nonce', async () => {
        const nonce = await votingToken.nonces(voter1.address);
        const expiry = BigInt(await networkHelpers.time.latest()) - 1n;
        const { v, r, s } = await signDelegation(voter2.address, nonce, expiry);

        await expect(votingToken.delegateBySig(voter2.address, nonce, expiry, v, r, s))
          .to.be.revertedWithCustomError(votingToken, 'LSP7VotesSignatureExpired')
          .withArgs(expiry);
        expect(await votingToken.nonces(voter1.address)).to.equal(nonce);
      });

      it('reverts when the signed nonce is not the current nonce', async () => {
        const nonce = (await votingToken.nonces(voter1.address)) + 1n;
        const expiry = BigInt((await networkHelpers.time.latest()) + 3600);
        const { v, r, s } = await signDelegation(voter2.address, nonce, expiry);

        await expect(votingToken.delegateBySig(voter2.address, nonce, expiry, v, r, s))
          .to.be.revertedWithCustomError(votingToken, 'LSP7VotesInvalidNonce')
          .withArgs(voter1.address, nonce);
      });
    });
  }

  registerDelegateBySigTests('LSP7Votes', async (signer) =>
    new MyVotingToken__factory(signer).deploy(),
  );

  registerDelegateBySigTests('LSP7VotesInitAbstract', async (signer) => {
    const deployed = await new MyVotingTokenInit__factory(signer).deploy();
    await deployed.initialize('MyVotingToken', 'MYVTKN', signer.address, 0, false, '1');
    return deployed;
  });
});
