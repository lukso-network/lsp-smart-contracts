// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.13;

import "forge-std/Test.sol";

import {UniversalProfile} from "@lukso/universalprofile-contracts/contracts/UniversalProfile.sol";
import {UniversalProfileInit} from "@lukso/universalprofile-contracts/contracts/UniversalProfileInit.sol";
import {LSP6KeyManager} from "@lukso/lsp6-contracts/contracts/LSP6KeyManager.sol";
import {LSP6KeyManagerInit} from "@lukso/lsp6-contracts/contracts/LSP6KeyManagerInit.sol";
import {
    _LSP6KEY_ADDRESSPERMISSIONS_PERMISSIONS_PREFIX,
    ALL_REGULAR_PERMISSIONS
} from "@lukso/lsp6-contracts/contracts/LSP6Constants.sol";

import {ILSP23LinkedContractsFactory} from "../contracts/ILSP23LinkedContractsFactory.sol";
import {LSP23LinkedContractsFactoryV2} from "../contracts/LSP23LinkedContractsFactory-v2.sol";
import {UniversalProfileInitPostDeploymentModule} from "../contracts/modules/UniversalProfileInitPostDeploymentModule.sol";

/**
 * @dev Secondary contract that accepts value on deployment.
 * The LSP6 Key Manager cannot be funded, so it cannot be used to test the secondary funding amount.
 */
contract PayableLinkedContract {
    address public immutable PRIMARY_CONTRACT;

    constructor(address primaryContract) payable {
        PRIMARY_CONTRACT = primaryContract;
    }
}

/**
 * @dev Secondary contract, used behind an ERC1167 proxy, that accepts value on initialization.
 */
contract PayableLinkedContractInit {
    address public primaryContract;

    function initialize(address primaryContract_) external payable {
        require(primaryContract == address(0), "already initialized");
        primaryContract = primaryContract_;
    }
}

/**
 * @dev Verifies that in `LSP23LinkedContractsFactoryV2`, the addresses of the linked
 * contracts do not depend on `fundingAmount` (primary or secondary), on both deployment paths.
 *
 * By design, deployments that differ only in their funding amounts target the same pair of
 * addresses so the same contracts keep the same addresses across chains with different or no
 * funding. If a deployment executes first with different funding, a later deployment of the
 * same parameters reverts with the sender keeping its value, the deployed contracts have the
 * intended ownership and permissions, and the contracts can be funded via a plain transfer.
 */
contract LSP23FundingAmountTest is Test {
    struct ERC1167Inputs {
        ILSP23LinkedContractsFactory.PrimaryContractDeploymentInit primary;
        ILSP23LinkedContractsFactory.SecondaryContractDeploymentInit secondary;
        address postDeploymentModule;
        bytes postDeploymentModuleCalldata;
    }

    struct ConstructorInputs {
        ILSP23LinkedContractsFactory.PrimaryContractDeployment primary;
        ILSP23LinkedContractsFactory.SecondaryContractDeployment secondary;
        address postDeploymentModule;
        bytes postDeploymentModuleCalldata;
    }

    struct Pair {
        address primary;
        address secondary;
    }

    bytes32 internal constant SALT = keccak256("LSP23FundingAmountTest");
    uint256 internal constant FUNDING_AMOUNT = 2 ether;

    ILSP23LinkedContractsFactory internal factory;

    UniversalProfileInit internal universalProfileInit;
    LSP6KeyManagerInit internal keyManagerInit;
    UniversalProfileInitPostDeploymentModule internal postDeploymentModule;
    PayableLinkedContractInit internal payableLinkedContractInit;

    address internal controller;
    address internal firstDeployer;
    address internal secondDeployer;

    function setUp() public {
        factory = new LSP23LinkedContractsFactoryV2();

        universalProfileInit = new UniversalProfileInit();
        keyManagerInit = new LSP6KeyManagerInit();
        postDeploymentModule = new UniversalProfileInitPostDeploymentModule();
        payableLinkedContractInit = new PayableLinkedContractInit();

        controller = makeAddr("controller");
        firstDeployer = makeAddr("firstDeployer");
        secondDeployer = makeAddr("secondDeployer");
    }

    // ERC1167 proxies deployment
    // --------------------------

    function test_ERC1167_PredictedAddressesDoNotDependOnFundingAmount()
        public
    {
        uint256[2][6] memory amounts = _fundingAmounts();
        Pair[] memory pairs = new Pair[](amounts.length);

        for (uint256 i = 0; i < amounts.length; i++) {
            pairs[i] = _predict(
                _payableProxies(SALT, amounts[i][0], amounts[i][1])
            );
        }

        _assertAllPairsEqual(pairs);
    }

    function testFuzz_ERC1167_PredictedAddressesDoNotDependOnFundingAmount(
        uint128 primaryFundingAmount,
        uint128 secondaryFundingAmount
    ) public {
        _assertEqPairs(
            _predict(_payableProxies(SALT, 0, 0)),
            _predict(
                _payableProxies(
                    SALT,
                    primaryFundingAmount,
                    secondaryFundingAmount
                )
            )
        );
    }

    function test_ERC1167_UniversalProfile_UnfundedThenFunded() public {
        Pair memory deployed = _deployFirstThenExpectRevert(
            _universalProfileProxies(SALT, 0),
            _universalProfileProxies(SALT, FUNDING_AMOUNT)
        );

        _assertUniversalProfileProxies(deployed);
        _assertPlainTransferFunds(deployed.primary, FUNDING_AMOUNT);
    }

    function test_ERC1167_UniversalProfile_FundedThenUnfunded() public {
        Pair memory deployed = _deployFirstThenExpectRevert(
            _universalProfileProxies(SALT, FUNDING_AMOUNT),
            _universalProfileProxies(SALT, 0)
        );

        _assertUniversalProfileProxies(deployed);
    }

    function test_ERC1167_SecondaryFundingAmount() public {
        Pair memory deployed = _deployFirstThenExpectRevert(
            _payableProxies(SALT, 0, 0),
            _payableProxies(SALT, 0, FUNDING_AMOUNT)
        );

        assertEq(
            PayableLinkedContractInit(deployed.secondary).primaryContract(),
            deployed.primary
        );
    }

    // Contracts deployment (with constructor)
    // ---------------------------------------

    function test_Constructor_PredictedAddressesDoNotDependOnFundingAmount()
        public
    {
        uint256[2][6] memory amounts = _fundingAmounts();
        Pair[] memory pairs = new Pair[](amounts.length);

        for (uint256 i = 0; i < amounts.length; i++) {
            pairs[i] = _predict(
                _payableContracts(SALT, amounts[i][0], amounts[i][1])
            );
        }

        _assertAllPairsEqual(pairs);
    }

    function testFuzz_Constructor_PredictedAddressesDoNotDependOnFundingAmount(
        uint128 primaryFundingAmount,
        uint128 secondaryFundingAmount
    ) public {
        _assertEqPairs(
            _predict(_payableContracts(SALT, 0, 0)),
            _predict(
                _payableContracts(
                    SALT,
                    primaryFundingAmount,
                    secondaryFundingAmount
                )
            )
        );
    }

    function test_Constructor_UniversalProfile_UnfundedThenFunded() public {
        Pair memory deployed = _deployFirstThenExpectRevert(
            _universalProfileContracts(SALT, 0),
            _universalProfileContracts(SALT, FUNDING_AMOUNT)
        );

        _assertUniversalProfileContracts(deployed);
        _assertPlainTransferFunds(deployed.primary, FUNDING_AMOUNT);
    }

    function test_Constructor_UniversalProfile_FundedThenUnfunded() public {
        Pair memory deployed = _deployFirstThenExpectRevert(
            _universalProfileContracts(SALT, FUNDING_AMOUNT),
            _universalProfileContracts(SALT, 0)
        );

        _assertUniversalProfileContracts(deployed);
    }

    function test_Constructor_SecondaryFundingAmount() public {
        Pair memory deployed = _deployFirstThenExpectRevert(
            _payableContracts(SALT, 0, 0),
            _payableContracts(SALT, 0, FUNDING_AMOUNT)
        );

        assertEq(
            PayableLinkedContract(deployed.secondary).PRIMARY_CONTRACT(),
            deployed.primary
        );
    }

    // Deployment inputs
    // -----------------

    /// @dev Combinations of (primary, secondary) funding amounts. The last three have the same sum.
    function _fundingAmounts()
        internal
        pure
        returns (uint256[2][6] memory amounts)
    {
        amounts[0] = [uint256(0), 0];
        amounts[1] = [FUNDING_AMOUNT, 0];
        amounts[2] = [uint256(0), FUNDING_AMOUNT];
        amounts[3] = [FUNDING_AMOUNT, FUNDING_AMOUNT];
        amounts[4] = [2 * FUNDING_AMOUNT, 0];
        amounts[5] = [uint256(0), 2 * FUNDING_AMOUNT];
    }

    /// @dev Universal Profile + Key Manager proxies, set up by the post deployment module.
    function _universalProfileProxies(
        bytes32 salt,
        uint256 primaryFundingAmount
    ) internal view returns (ERC1167Inputs memory inputs) {
        inputs.primary = ILSP23LinkedContractsFactory
            .PrimaryContractDeploymentInit({
                salt: salt,
                fundingAmount: primaryFundingAmount,
                implementationContract: address(universalProfileInit),
                initializationCalldata: abi.encodeCall(
                    UniversalProfileInit.initialize,
                    (address(postDeploymentModule))
                )
            });
        inputs.secondary = ILSP23LinkedContractsFactory
            .SecondaryContractDeploymentInit({
                fundingAmount: 0,
                implementationContract: address(keyManagerInit),
                initializationCalldata: abi.encodePacked(
                    LSP6KeyManagerInit.initialize.selector
                ),
                addPrimaryContractAddress: true,
                extraInitializationParams: ""
            });

        bytes32[] memory dataKeys = new bytes32[](1);
        bytes[] memory dataValues = new bytes[](1);
        dataKeys[0] = _controllerPermissionsDataKey();
        dataValues[0] = abi.encodePacked(ALL_REGULAR_PERMISSIONS);

        inputs.postDeploymentModule = address(postDeploymentModule);
        inputs.postDeploymentModuleCalldata = abi.encode(dataKeys, dataValues);
    }

    /// @dev Universal Profile proxy + a secondary proxy that can be funded.
    function _payableProxies(
        bytes32 salt,
        uint256 primaryFundingAmount,
        uint256 secondaryFundingAmount
    ) internal view returns (ERC1167Inputs memory inputs) {
        inputs.primary = ILSP23LinkedContractsFactory
            .PrimaryContractDeploymentInit({
                salt: salt,
                fundingAmount: primaryFundingAmount,
                implementationContract: address(universalProfileInit),
                initializationCalldata: abi.encodeCall(
                    UniversalProfileInit.initialize,
                    (controller)
                )
            });
        inputs.secondary = ILSP23LinkedContractsFactory
            .SecondaryContractDeploymentInit({
                fundingAmount: secondaryFundingAmount,
                implementationContract: address(payableLinkedContractInit),
                initializationCalldata: abi.encodePacked(
                    PayableLinkedContractInit.initialize.selector
                ),
                addPrimaryContractAddress: true,
                extraInitializationParams: ""
            });
    }

    /// @dev Universal Profile + Key Manager, deployed with their constructors.
    function _universalProfileContracts(
        bytes32 salt,
        uint256 primaryFundingAmount
    ) internal view returns (ConstructorInputs memory inputs) {
        inputs.primary = ILSP23LinkedContractsFactory
            .PrimaryContractDeployment({
                salt: salt,
                fundingAmount: primaryFundingAmount,
                creationBytecode: abi.encodePacked(
                    type(UniversalProfile).creationCode,
                    abi.encode(controller)
                )
            });
        inputs.secondary = ILSP23LinkedContractsFactory
            .SecondaryContractDeployment({
                fundingAmount: 0,
                creationBytecode: type(LSP6KeyManager).creationCode,
                addPrimaryContractAddress: true,
                extraConstructorParams: ""
            });
    }

    /// @dev Universal Profile + a secondary contract that can be funded, deployed with their constructors.
    function _payableContracts(
        bytes32 salt,
        uint256 primaryFundingAmount,
        uint256 secondaryFundingAmount
    ) internal view returns (ConstructorInputs memory inputs) {
        inputs.primary = ILSP23LinkedContractsFactory
            .PrimaryContractDeployment({
                salt: salt,
                fundingAmount: primaryFundingAmount,
                creationBytecode: abi.encodePacked(
                    type(UniversalProfile).creationCode,
                    abi.encode(controller)
                )
            });
        inputs.secondary = ILSP23LinkedContractsFactory
            .SecondaryContractDeployment({
                fundingAmount: secondaryFundingAmount,
                creationBytecode: type(PayableLinkedContract).creationCode,
                addPrimaryContractAddress: true,
                extraConstructorParams: ""
            });
    }

    function _controllerPermissionsDataKey() internal view returns (bytes32) {
        return
            bytes32(
                bytes.concat(
                    _LSP6KEY_ADDRESSPERMISSIONS_PERMISSIONS_PREFIX,
                    bytes2(0),
                    bytes20(controller)
                )
            );
    }

    // Factory calls
    // -------------

    function _predict(
        ERC1167Inputs memory inputs
    ) internal view returns (Pair memory pair) {
        (pair.primary, pair.secondary) = factory.computeERC1167Addresses(
            inputs.primary,
            inputs.secondary,
            inputs.postDeploymentModule,
            inputs.postDeploymentModuleCalldata
        );
    }

    function _predict(
        ConstructorInputs memory inputs
    ) internal view returns (Pair memory pair) {
        (pair.primary, pair.secondary) = factory.computeAddresses(
            inputs.primary,
            inputs.secondary,
            inputs.postDeploymentModule,
            inputs.postDeploymentModuleCalldata
        );
    }

    /// @dev Gives `deployer` exactly the value of the deployment, then deploys from `deployer`.
    function _deploy(
        ERC1167Inputs memory inputs,
        address deployer
    ) internal returns (Pair memory pair) {
        uint256 value = inputs.primary.fundingAmount +
            inputs.secondary.fundingAmount;

        vm.deal(deployer, value);
        vm.prank(deployer);
        (pair.primary, pair.secondary) = factory.deployERC1167Proxies{
            value: value
        }(
            inputs.primary,
            inputs.secondary,
            inputs.postDeploymentModule,
            inputs.postDeploymentModuleCalldata
        );
    }

    function _deploy(
        ConstructorInputs memory inputs,
        address deployer
    ) internal returns (Pair memory pair) {
        uint256 value = inputs.primary.fundingAmount +
            inputs.secondary.fundingAmount;

        vm.deal(deployer, value);
        vm.prank(deployer);
        (pair.primary, pair.secondary) = factory.deployContracts{value: value}(
            inputs.primary,
            inputs.secondary,
            inputs.postDeploymentModule,
            inputs.postDeploymentModuleCalldata
        );
    }

    // Checks
    // ------

    /**
     * @dev Deploys `first`, then checks that `second` (differing only in funding) targets
     * the same pair and reverts while `secondDeployer` keeps its value.
     */
    function _deployFirstThenExpectRevert(
        ERC1167Inputs memory first,
        ERC1167Inputs memory second
    ) internal returns (Pair memory firstPair) {
        Pair memory firstPredicted = _predict(first);
        _assertEqPairs(firstPredicted, _predict(second));

        firstPair = _deploy(first, firstDeployer);
        _assertEqPairs(firstPair, firstPredicted);
        _assertBalances(
            firstPair,
            first.primary.fundingAmount,
            first.secondary.fundingAmount
        );

        vm.expectRevert("ERC1167: create2 failed");
        _deploy(second, secondDeployer);

        _assertAfterRevertedDeployment(
            firstPair,
            first.primary.fundingAmount,
            first.secondary.fundingAmount,
            second.primary.fundingAmount + second.secondary.fundingAmount
        );
    }

    function _deployFirstThenExpectRevert(
        ConstructorInputs memory first,
        ConstructorInputs memory second
    ) internal returns (Pair memory firstPair) {
        Pair memory firstPredicted = _predict(first);
        _assertEqPairs(firstPredicted, _predict(second));

        firstPair = _deploy(first, firstDeployer);
        _assertEqPairs(firstPair, firstPredicted);
        _assertBalances(
            firstPair,
            first.primary.fundingAmount,
            first.secondary.fundingAmount
        );

        vm.expectRevert("Create2: Failed on deploy");
        _deploy(second, secondDeployer);

        _assertAfterRevertedDeployment(
            firstPair,
            first.primary.fundingAmount,
            first.secondary.fundingAmount,
            second.primary.fundingAmount + second.secondary.fundingAmount
        );
    }

    /**
     * @dev The first deployment keeps its balances and the second deployer keeps its value.
     */
    function _assertAfterRevertedDeployment(
        Pair memory firstPair,
        uint256 firstPrimaryFundingAmount,
        uint256 firstSecondaryFundingAmount,
        uint256 secondValue
    ) internal {
        _assertBalances(
            firstPair,
            firstPrimaryFundingAmount,
            firstSecondaryFundingAmount
        );
        assertEq(firstDeployer.balance, 0);
        assertEq(secondDeployer.balance, secondValue);
        assertEq(address(factory).balance, 0);
    }

    /// @dev Verifies that `secondDeployer` can fund an already deployed contract via a plain transfer.
    function _assertPlainTransferFunds(
        address target,
        uint256 amount
    ) internal {
        uint256 targetBalanceBefore = target.balance;
        uint256 senderBalanceBefore = secondDeployer.balance;

        vm.prank(secondDeployer);
        (bool success, ) = target.call{value: amount}("");
        assertTrue(success, "plain transfer failed");

        assertEq(target.balance, targetBalanceBefore + amount);
        assertEq(secondDeployer.balance, senderBalanceBefore - amount);
    }

    /// @dev All predicted pairs for deployments differing only in funding amounts must match.
    function _assertAllPairsEqual(Pair[] memory pairs) internal {
        for (uint256 i = 1; i < pairs.length; i++) {
            _assertEqPairs(pairs[0], pairs[i]);
        }
    }

    function _assertEqPairs(Pair memory a, Pair memory b) internal {
        assertEq(a.primary, b.primary, "different primary address");
        assertEq(a.secondary, b.secondary, "different secondary address");
    }

    function _assertBalances(
        Pair memory pair,
        uint256 primaryBalance,
        uint256 secondaryBalance
    ) internal {
        assertEq(pair.primary.balance, primaryBalance);
        assertEq(pair.secondary.balance, secondaryBalance);
    }

    /// @dev The Universal Profile is owned by its Key Manager and `controller` has its permissions.
    function _assertUniversalProfileProxies(Pair memory pair) internal {
        UniversalProfileInit universalProfile = UniversalProfileInit(
            payable(pair.primary)
        );

        assertEq(universalProfile.owner(), pair.secondary);
        assertEq(LSP6KeyManagerInit(pair.secondary).target(), pair.primary);
        assertEq(
            universalProfile.getData(_controllerPermissionsDataKey()),
            abi.encodePacked(ALL_REGULAR_PERMISSIONS)
        );
    }

    /// @dev The Universal Profile is owned by `controller` and linked to its Key Manager.
    function _assertUniversalProfileContracts(Pair memory pair) internal {
        assertEq(UniversalProfile(payable(pair.primary)).owner(), controller);
        assertEq(LSP6KeyManager(pair.secondary).target(), pair.primary);
    }
}
