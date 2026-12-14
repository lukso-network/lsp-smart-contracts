<!-- This file is auto-generated. Do not edit! -->
<!-- Check `@lukso-network/lsp-smart-contracts/CONTRIBUTING.md#solidity-code-comments` for more information. -->

# LSP7VotesInitAbstract

:::info Standard Specifications

[`LSP-7-DigitalAsset`](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md)

:::
:::info Solidity implementation

[`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)

:::

Extension of LSP7 to support Compound-like voting and delegation. This version is more generic than Compound's, and supports token supply up to 2^224^

- 1, while COMP is limited to 2^96^

-

1. This extension keeps a history (checkpoints) of each account's vote power. Vote power can be delegated either by calling the [`delegate`](#delegate) function directly, or by providing a signature to be used with [`delegateBySig`](#delegatebysig). Voting power can be queried through the public accessors [`getVotes`](#getvotes) and [`getPastVotes`](#getpastvotes). By default, token balance does not account for voting power. This makes transfers cheaper. The downside is that it requires users to delegate to themselves in order to activate checkpoints and have their voting power tracked.

## Public Methods

Public methods are accessible externally from users, allowing interaction with this function from dApps or other smart contracts.
When marked as 'public', a method can be called both externally and internally, on the other hand, when marked as 'external', a method can only be called externally.

### fallback

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#fallback)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)

:::

```solidity
fallback(bytes calldata callData) external payable returns (bytes memory);
```

<br/>

### receive

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#receive)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)

:::

```solidity
receive() external payable;
```

<br/>

### CLOCK_MODE

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#clock_mode)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Function signature: `CLOCK_MODE()`
- Function selector: `0x4bf5d7e9`

:::

```solidity
function CLOCK_MODE() external view returns (string);
```

Description of the clock

#### Returns

| Name |   Type   | Description |
| ---- | :------: | ----------- |
| `0`  | `string` | -           |

<br/>

### DOMAIN_SEPARATOR

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#domain_separator)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Function signature: `DOMAIN_SEPARATOR()`
- Function selector: `0x3644e515`

:::

```solidity
function DOMAIN_SEPARATOR() external view returns (bytes32);
```

#### Returns

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| `0`  | `bytes32` | -           |

<br/>

### authorizeOperator

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#authorizeoperator)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Function signature: `authorizeOperator(address,uint256,bytes)`
- Function selector: `0xb49506fd`

:::

:::danger

To avoid front-running and Allowance Double-Spend Exploit when increasing or decreasing the authorized amount of an operator, it is advised to use the [`increaseAllowance`](#increaseallowance) and [`decreaseAllowance`](#decreaseallowance) functions. For more information, see: https://docs.google.com/document/d/1YLPtQxZu1UAvO9cZ1O2RPXBbT0mooh4DYKjA_jp-RLM/

:::

```solidity
function authorizeOperator(
  address operator,
  uint256 amount,
  bytes operatorNotificationData
) external nonpayable;
```

Sets an `amount` of tokens that an `operator` has access from the caller's balance (allowance). See [`authorizedAmountFor`](#authorizedamountfor). Notify the operator based on the LSP1-UniversalReceiver standard

<blockquote>

**Requirements:**

- `operator` cannot be the zero address.

</blockquote>

<blockquote>

**Emitted events:**

- [`OperatorAuthorizationChanged`](#operatorauthorizationchanged) when allowance is given to a new operator or an existing operator's allowance is updated.

</blockquote>

#### Parameters

| Name                       |   Type    | Description                                            |
| -------------------------- | :-------: | ------------------------------------------------------ |
| `operator`                 | `address` | The address to authorize as an operator.               |
| `amount`                   | `uint256` | The allowance amount of tokens operator has access to. |
| `operatorNotificationData` |  `bytes`  | The data to notify the operator about via LSP1.        |

<br/>

### authorizedAmountFor

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#authorizedamountfor)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Function signature: `authorizedAmountFor(address,address)`
- Function selector: `0x65aeaa95`

:::

:::info

If this function is called with the same address for `operator` and `tokenOwner`, it will simply read the `tokenOwner`'s balance (since a tokenOwner is its own operator).

:::

```solidity
function authorizedAmountFor(
  address operator,
  address tokenOwner
) external view returns (uint256);
```

Get the amount of tokens `operator` address has access to from `tokenOwner`. Operators can send and burn tokens on behalf of their owners.

#### Parameters

| Name         |   Type    | Description                                                |
| ------------ | :-------: | ---------------------------------------------------------- |
| `operator`   | `address` | The operator's address to query the authorized amount for. |
| `tokenOwner` | `address` | The token owner that `operator` has allowance on.          |

#### Returns

| Name |   Type    | Description                                                                             |
| ---- | :-------: | --------------------------------------------------------------------------------------- |
| `0`  | `uint256` | The amount of tokens the `operator`'s address has access on the `tokenOwner`'s balance. |

<br/>

### balanceOf

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#balanceof)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Function signature: `balanceOf(address)`
- Function selector: `0x70a08231`

:::

```solidity
function balanceOf(address tokenOwner) external view returns (uint256);
```

Get the number of tokens owned by `tokenOwner`. If the token is divisible (the [`decimals`](#decimals) function returns `18`), the amount returned should be divided by 1e18 to get a better picture of the actual balance of the `tokenOwner`. _Example:_ `balanceOf(someAddress) -> 42_000_000_000_000_000_000 / 1e18 = 42 tokens`

#### Parameters

| Name         |   Type    | Description                                               |
| ------------ | :-------: | --------------------------------------------------------- |
| `tokenOwner` | `address` | The address of the token holder to query the balance for. |

#### Returns

| Name |   Type    | Description                                 |
| ---- | :-------: | ------------------------------------------- |
| `0`  | `uint256` | The amount of tokens owned by `tokenOwner`. |

<br/>

### batchCalls

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#batchcalls)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Function signature: `batchCalls(bytes[])`
- Function selector: `0x6963d438`

:::

:::info

It's not possible to send value along the functions call due to the use of `delegatecall`.

:::

```solidity
function batchCalls(bytes[] data) external nonpayable returns (bytes[] results);
```

_Executing the following batch of abi-encoded function calls on the contract: `data`._

Allows a caller to batch different function calls in one call. Perform a `delegatecall` on self, to call different functions with preserving the context.

#### Parameters

| Name   |   Type    | Description                                                          |
| ------ | :-------: | -------------------------------------------------------------------- |
| `data` | `bytes[]` | An array of ABI encoded function calls to be called on the contract. |

#### Returns

| Name      |   Type    | Description                                                      |
| --------- | :-------: | ---------------------------------------------------------------- |
| `results` | `bytes[]` | An array of abi-encoded data returned by the functions executed. |

<br/>

### checkpoints

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#checkpoints)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Function signature: `checkpoints(address,uint32)`
- Function selector: `0xf1127ed8`

:::

```solidity
function checkpoints(address account, uint32 pos)
  external view
  returns (struct LSP7VotesInitAbstract.Checkpoint);
```

Get the `pos`-th checkpoint for `account`.

#### Parameters

| Name      |   Type    | Description |
| --------- | :-------: | ----------- |
| `account` | `address` | -           |
| `pos`     | `uint32`  | -           |

#### Returns

| Name |                   Type                    | Description |
| ---- | :---------------------------------------: | ----------- |
| `0`  | `struct LSP7VotesInitAbstract.Checkpoint` | -           |

<br/>

### clock

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#clock)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Function signature: `clock()`
- Function selector: `0x91ddadf4`

:::

```solidity
function clock() external view returns (uint48);
```

Clock used for flagging checkpoints. Can be overridden to implement timestamp based checkpoints (and voting).

#### Returns

| Name |   Type   | Description |
| ---- | :------: | ----------- |
| `0`  | `uint48` | -           |

<br/>

### decimals

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#decimals)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Function signature: `decimals()`
- Function selector: `0x313ce567`

:::

```solidity
function decimals() external view returns (uint8);
```

Returns the number of decimals used to get its user representation. If the asset contract has been set to be non-divisible via the `isNonDivisible_` parameter in the `constructor`, the decimals returned will be `0`. Otherwise `18` is the common value.

#### Returns

| Name |  Type   | Description                                                             |
| ---- | :-----: | ----------------------------------------------------------------------- |
| `0`  | `uint8` | the number of decimals. If `0` is returned, the asset is non-divisible. |

<br/>

### decreaseAllowance

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#decreaseallowance)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Function signature: `decreaseAllowance(address,address,uint256,bytes)`
- Function selector: `0x78381670`

:::

:::info

This function in the LSP7 contract can be used as a prevention mechanism against the double spending allowance vulnerability.

:::

```solidity
function decreaseAllowance(
  address operator,
  address tokenOwner,
  uint256 subtractedAmount,
  bytes operatorNotificationData
) external nonpayable;
```

_Decrease the allowance of `operator` by -`subtractedAmount`_

Atomically decreases the allowance granted to `operator` by the caller. This is an alternative approach to [`authorizeOperator`](#authorizeoperator) that can be used as a mitigation for the double spending allowance problem. Notify the operator based on the LSP1-UniversalReceiver standard

<blockquote>

**Requirements:**

- `operator` cannot be the zero address.
- `operator` must have allowance for the caller of at least `subtractedAmount`.

</blockquote>

<blockquote>

**Emitted events:**

- [`OperatorAuthorizationChanged`](#operatorauthorizationchanged) event indicating the updated allowance after decreasing it.
- [`OperatorRevoked`](#operatorrevoked) event if `subtractedAmount` is the full allowance, indicating `operator` does not have any alauthorizedAmountForlowance left for `msg.sender`.

</blockquote>

#### Parameters

| Name                       |   Type    | Description                                            |
| -------------------------- | :-------: | ------------------------------------------------------ |
| `operator`                 | `address` | The operator to decrease allowance for `msg.sender`    |
| `tokenOwner`               | `address` | The address of the token owner.                        |
| `subtractedAmount`         | `uint256` | The amount to decrease by in the operator's allowance. |
| `operatorNotificationData` |  `bytes`  | -                                                      |

<br/>

### delegate

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#delegate)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Function signature: `delegate(address)`
- Function selector: `0x5c19a95c`

:::

```solidity
function delegate(address delegatee) external nonpayable;
```

Delegate votes from the sender to `delegatee`.

#### Parameters

| Name        |   Type    | Description |
| ----------- | :-------: | ----------- |
| `delegatee` | `address` | -           |

<br/>

### delegateBySig

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#delegatebysig)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Function signature: `delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)`
- Function selector: `0xc3cda520`

:::

```solidity
function delegateBySig(
  address delegatee,
  uint256 nonce,
  uint256 expiry,
  uint8 v,
  bytes32 r,
  bytes32 s
) external nonpayable;
```

Delegates votes from signer to `delegatee`

#### Parameters

| Name        |   Type    | Description |
| ----------- | :-------: | ----------- |
| `delegatee` | `address` | -           |
| `nonce`     | `uint256` | -           |
| `expiry`    | `uint256` | -           |
| `v`         |  `uint8`  | -           |
| `r`         | `bytes32` | -           |
| `s`         | `bytes32` | -           |

<br/>

### delegates

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#delegates)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Function signature: `delegates(address)`
- Function selector: `0x587cde1e`

:::

```solidity
function delegates(address account) external view returns (address);
```

Get the address `account` is currently delegating to.

#### Parameters

| Name      |   Type    | Description |
| --------- | :-------: | ----------- |
| `account` | `address` | -           |

#### Returns

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| `0`  | `address` | -           |

<br/>

### eip712Domain

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#eip712domain)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Function signature: `eip712Domain()`
- Function selector: `0x84b0196e`

:::

```solidity
function eip712Domain()
  external
  view
  returns (
    bytes1 fields,
    string name,
    string version,
    uint256 chainId,
    address verifyingContract,
    bytes32 salt,
    uint256[] extensions
  );
```

See [`EIP-5267`](#eip-5267). _Available since v4.9._

#### Returns

| Name                |    Type     | Description |
| ------------------- | :---------: | ----------- |
| `fields`            |  `bytes1`   | -           |
| `name`              |  `string`   | -           |
| `version`           |  `string`   | -           |
| `chainId`           |  `uint256`  | -           |
| `verifyingContract` |  `address`  | -           |
| `salt`              |  `bytes32`  | -           |
| `extensions`        | `uint256[]` | -           |

<br/>

### getData

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#getdata)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Function signature: `getData(bytes32)`
- Function selector: `0x54f6127f`

:::

```solidity
function getData(bytes32 dataKey) external view returns (bytes dataValue);
```

_Reading the ERC725Y storage for data key `dataKey` returned the following value: `dataValue`._

Get in the ERC725Y storage the bytes data stored at a specific data key `dataKey`.

#### Parameters

| Name      |   Type    | Description                                   |
| --------- | :-------: | --------------------------------------------- |
| `dataKey` | `bytes32` | The data key for which to retrieve the value. |

#### Returns

| Name        |  Type   | Description                                          |
| ----------- | :-----: | ---------------------------------------------------- |
| `dataValue` | `bytes` | The bytes value stored under the specified data key. |

<br/>

### getDataBatch

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#getdatabatch)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Function signature: `getDataBatch(bytes32[])`
- Function selector: `0xdedff9c6`

:::

```solidity
function getDataBatch(
  bytes32[] dataKeys
) external view returns (bytes[] dataValues);
```

_Reading the ERC725Y storage for data keys `dataKeys` returned the following values: `dataValues`._

Get in the ERC725Y storage the bytes data stored at multiple data keys `dataKeys`.

#### Parameters

| Name       |    Type     | Description                                |
| ---------- | :---------: | ------------------------------------------ |
| `dataKeys` | `bytes32[]` | The array of keys which values to retrieve |

#### Returns

| Name         |   Type    | Description                               |
| ------------ | :-------: | ----------------------------------------- |
| `dataValues` | `bytes[]` | The array of data stored at multiple keys |

<br/>

### getOperatorsOf

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#getoperatorsof)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Function signature: `getOperatorsOf(address)`
- Function selector: `0xd72fc29a`

:::

```solidity
function getOperatorsOf(address tokenOwner) external view returns (address[]);
```

Returns all `operator` addresses that are allowed to transfer or burn on behalf of `tokenOwner`.

#### Parameters

| Name         |   Type    | Description                               |
| ------------ | :-------: | ----------------------------------------- |
| `tokenOwner` | `address` | The token owner to get the operators for. |

#### Returns

| Name |    Type     | Description                                                                         |
| ---- | :---------: | ----------------------------------------------------------------------------------- |
| `0`  | `address[]` | An array of operators allowed to transfer or burn tokens on behalf of `tokenOwner`. |

<br/>

### getPastTotalSupply

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#getpasttotalsupply)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Function signature: `getPastTotalSupply(uint256)`
- Function selector: `0x8e539e8c`

:::

```solidity
function getPastTotalSupply(uint256 timepoint) external view returns (uint256);
```

Retrieve the `totalSupply` at the end of `timepoint`. Note, this value is the sum of all balances. It is NOT the sum of all the delegated votes!

<blockquote>

**Requirements:**

- `timepoint` must be in the past

</blockquote>

#### Parameters

| Name        |   Type    | Description |
| ----------- | :-------: | ----------- |
| `timepoint` | `uint256` | -           |

#### Returns

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| `0`  | `uint256` | -           |

<br/>

### getPastVotes

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#getpastvotes)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Function signature: `getPastVotes(address,uint256)`
- Function selector: `0x3a46b1a8`

:::

```solidity
function getPastVotes(
  address account,
  uint256 timepoint
) external view returns (uint256);
```

Retrieve the number of votes for `account` at the end of `timepoint`.

<blockquote>

**Requirements:**

- `timepoint` must be in the past

</blockquote>

#### Parameters

| Name        |   Type    | Description |
| ----------- | :-------: | ----------- |
| `account`   | `address` | -           |
| `timepoint` | `uint256` | -           |

#### Returns

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| `0`  | `uint256` | -           |

<br/>

### getVotes

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#getvotes)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Function signature: `getVotes(address)`
- Function selector: `0x9ab24eb0`

:::

```solidity
function getVotes(address account) external view returns (uint256);
```

Gets the current votes balance for `account`

#### Parameters

| Name      |   Type    | Description |
| --------- | :-------: | ----------- |
| `account` | `address` | -           |

#### Returns

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| `0`  | `uint256` | -           |

<br/>

### increaseAllowance

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#increaseallowance)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Function signature: `increaseAllowance(address,uint256,bytes)`
- Function selector: `0x2bc1da82`

:::

:::info

This function in the LSP7 contract can be used as a prevention mechanism against double spending allowance vulnerability.

:::

```solidity
function increaseAllowance(
  address operator,
  uint256 addedAmount,
  bytes operatorNotificationData
) external nonpayable;
```

_Increase the allowance of `operator` by +`addedAmount`_

Atomically increases the allowance granted to `operator` by the caller. This is an alternative approach to [`authorizeOperator`](#authorizeoperator) that can be used as a mitigation for the double spending allowance problem. Notify the operator based on the LSP1-UniversalReceiver standard

<blockquote>

**Requirements:**

- `operator` cannot be the same address as `msg.sender`
- `operator` cannot be the zero address.

</blockquote>

<blockquote>

**Emitted events:**

- [`OperatorAuthorizationChanged`](#operatorauthorizationchanged) indicating the updated allowance

</blockquote>

#### Parameters

| Name                       |   Type    | Description                                                             |
| -------------------------- | :-------: | ----------------------------------------------------------------------- |
| `operator`                 | `address` | The operator to increase the allowance for `msg.sender`                 |
| `addedAmount`              | `uint256` | The additional amount to add on top of the current operator's allowance |
| `operatorNotificationData` |  `bytes`  | -                                                                       |

<br/>

### nonces

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#nonces)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Function signature: `nonces(address)`
- Function selector: `0x7ecebe00`

:::

```solidity
function nonces(address owner) external view returns (uint256);
```

Reads the current nonce

#### Parameters

| Name    |   Type    | Description |
| ------- | :-------: | ----------- |
| `owner` | `address` | -           |

#### Returns

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| `0`  | `uint256` | -           |

<br/>

### numCheckpoints

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#numcheckpoints)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Function signature: `numCheckpoints(address)`
- Function selector: `0x6fcfff45`

:::

```solidity
function numCheckpoints(address account) external view returns (uint32);
```

Get number of checkpoints for `account`.

#### Parameters

| Name      |   Type    | Description |
| --------- | :-------: | ----------- |
| `account` | `address` | -           |

#### Returns

| Name |   Type   | Description |
| ---- | :------: | ----------- |
| `0`  | `uint32` | -           |

<br/>

### owner

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#owner)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Function signature: `owner()`
- Function selector: `0x8da5cb5b`

:::

```solidity
function owner() external view returns (address);
```

Returns the address of the current owner.

#### Returns

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| `0`  | `address` | -           |

<br/>

### renounceOwnership

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#renounceownership)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Function signature: `renounceOwnership()`
- Function selector: `0x715018a6`

:::

```solidity
function renounceOwnership() external nonpayable;
```

Leaves the contract without owner. It will not be possible to call `onlyOwner` functions. Can only be called by the current owner. NOTE: Renouncing ownership will leave the contract without an owner, thereby disabling any functionality that is only available to the owner.

<br/>

### revokeOperator

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#revokeoperator)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Function signature: `revokeOperator(address,address,bool,bytes)`
- Function selector: `0x30d0dc37`

:::

```solidity
function revokeOperator(
  address operator,
  address tokenOwner,
  bool notify,
  bytes operatorNotificationData
) external nonpayable;
```

Enables `tokenOwner` to remove `operator` for its tokens, disallowing it to send any amount of tokens on its behalf. This function also allows the `operator` to remove itself if it is the caller of this function

<blockquote>

**Requirements:**

- caller MUST be `operator` or `tokenOwner`
- `operator` cannot be the zero address.

</blockquote>

<blockquote>

**Emitted events:**

- [`OperatorRevoked`](#operatorrevoked) event with address of the operator being revoked for the caller (token holder).

</blockquote>

#### Parameters

| Name                       |   Type    | Description                                               |
| -------------------------- | :-------: | --------------------------------------------------------- |
| `operator`                 | `address` | The address to revoke as an operator.                     |
| `tokenOwner`               | `address` | The address of the token owner.                           |
| `notify`                   |  `bool`   | Boolean indicating whether to notify the operator or not. |
| `operatorNotificationData` |  `bytes`  | The data to notify the operator about via LSP1.           |

<br/>

### setData

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#setdata)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Function signature: `setData(bytes32,bytes)`
- Function selector: `0x7f23690c`

:::

:::caution Warning

**Note for developers:** despite the fact that this function is set as `payable`, the function is not intended to receive value (= native tokens). **An additional check has been implemented to ensure that `msg.value` sent was equal to 0**. If you want to allow this function to receive value in your inheriting contract, this function can be overridden to remove this check.

:::

```solidity
function setData(bytes32 dataKey, bytes dataValue) external payable;
```

_Setting the following data key value pair in the ERC725Y storage. Data key: `dataKey`, data value: `dataValue`._

Sets a single bytes value `dataValue` in the ERC725Y storage for a specific data key `dataKey`. The function is marked as payable to enable flexibility on child contracts. For instance to implement a fee mechanism for setting specific data.

<blockquote>

**Requirements:**

- SHOULD only be callable by the [`owner`](#owner).

</blockquote>

<blockquote>

**Emitted events:**

- [`DataChanged`](#datachanged) event.

</blockquote>

#### Parameters

| Name        |   Type    | Description                                |
| ----------- | :-------: | ------------------------------------------ |
| `dataKey`   | `bytes32` | The data key for which to set a new value. |
| `dataValue` |  `bytes`  | The new bytes value to set.                |

<br/>

### setDataBatch

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#setdatabatch)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Function signature: `setDataBatch(bytes32[],bytes[])`
- Function selector: `0x97902421`

:::

:::caution Warning

**Note for developers:** despite the fact that this function is set as `payable`, the function is not intended to receive value (= native tokens). **An additional check has been implemented to ensure that `msg.value` sent was equal to 0**. If you want to allow this function to receive value in your inheriting contract, this function can be overridden to remove this check.

:::

```solidity
function setDataBatch(bytes32[] dataKeys, bytes[] dataValues) external payable;
```

_Setting the following data key value pairs in the ERC725Y storage. Data keys: `dataKeys`, data values: `dataValues`._

Batch data setting function that behaves the same as [`setData`](#setdata) but allowing to set multiple data key/value pairs in the ERC725Y storage in the same transaction.

<blockquote>

**Requirements:**

- SHOULD only be callable by the [`owner`](#owner) of the contract.

</blockquote>

<blockquote>

**Emitted events:**

- [`DataChanged`](#datachanged) event **for each data key/value pair set**.

</blockquote>

#### Parameters

| Name         |    Type     | Description                                          |
| ------------ | :---------: | ---------------------------------------------------- |
| `dataKeys`   | `bytes32[]` | An array of data keys to set bytes values for.       |
| `dataValues` |  `bytes[]`  | An array of bytes values to set for each `dataKeys`. |

<br/>

### supportsInterface

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#supportsinterface)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Function signature: `supportsInterface(bytes4)`
- Function selector: `0x01ffc9a7`

:::

```solidity
function supportsInterface(bytes4 interfaceId) external view returns (bool);
```

See [`IERC165-supportsInterface`](#ierc165-supportsinterface).

#### Parameters

| Name          |   Type   | Description |
| ------------- | :------: | ----------- |
| `interfaceId` | `bytes4` | -           |

#### Returns

| Name |  Type  | Description |
| ---- | :----: | ----------- |
| `0`  | `bool` | -           |

<br/>

### totalSupply

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#totalsupply)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Function signature: `totalSupply()`
- Function selector: `0x18160ddd`

:::

```solidity
function totalSupply() external view returns (uint256);
```

Returns the number of existing tokens that have been minted in this contract.

#### Returns

| Name |   Type    | Description                    |
| ---- | :-------: | ------------------------------ |
| `0`  | `uint256` | The number of existing tokens. |

<br/>

### transfer

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#transfer)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Function signature: `transfer(address,address,uint256,bool,bytes)`
- Function selector: `0x760d9bba`

:::

:::info

if the `to` address is a contract that implements LSP1, it will always be notified via its `universalReceiver(...)` function, regardless if `force` is set to `true` or `false`.Note that token transfers revert when no allowance is given, including when the `amount` is `0`. This is to prevent this function from being used maliciously, such as performing zero-value token transfer phishing attacks.

:::

:::tip Hint

The `force` parameter **MUST be set to `true`** to transfer tokens to Externally Owned Accounts (EOAs) or contracts that do not implement the LSP1 Universal Receiver Standard. Otherwise the function will revert making the transfer fail.

:::

:::caution Warning

Be aware that when either the sender or the recipient can have logic that revert in their `universalReceiver(...)` function when being notified. This even if the `force` was set to `true`.

:::

```solidity
function transfer(
  address from,
  address to,
  uint256 amount,
  bool force,
  bytes data
) external nonpayable;
```

Transfers an `amount` of tokens from the `from` address to the `to` address and notify both sender and recipients via the LSP1 [`universalReceiver(...)`](#`universalreceiver) function. If the tokens are transferred by an operator on behalf of a token holder, the allowance for the operator will be decreased by `amount` once the token transfer has been completed (See [`authorizedAmountFor`](#authorizedamountfor)).

<blockquote>

**Requirements:**

- `from` cannot be the zero address.
- `to` cannot be the zero address.
- `from` and `to` cannot be the same address (`from` cannot send tokens to itself).
- `from` MUST have a balance of at least `amount` tokens.
- If the caller is not `from`, it must be an operator for `from` with an allowance of at least `amount` of tokens.

</blockquote>

<blockquote>

**Emitted events:**

- [`Transfer`](#transfer) event when tokens get successfully transferred.
- if the transfer is triggered by an operator, either the [`OperatorAuthorizationChanged`](#operatorauthorizationchanged) event will be emitted with the updated allowance or the [`OperatorRevoked`](#operatorrevoked) event will be emitted if the operator has no more allowance left.

</blockquote>

#### Parameters

| Name     |   Type    | Description                                                                                                                                                          |
| -------- | :-------: | -------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `from`   | `address` | The sender address.                                                                                                                                                  |
| `to`     | `address` | The recipient address.                                                                                                                                               |
| `amount` | `uint256` | The amount of tokens to transfer.                                                                                                                                    |
| `force`  |  `bool`   | When set to `true`, the `to` address CAN be any address. When set to `false`, the `to` address MUST be a contract that supports the LSP1 UniversalReceiver standard. |
| `data`   |  `bytes`  | Any additional data the caller wants included in the emitted event, and sent in the hooks of the `from` and `to` addresses.                                          |

<br/>

### transferBatch

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#transferbatch)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Function signature: `transferBatch(address[],address[],uint256[],bool[],bytes[])`
- Function selector: `0x2d7667c9`

:::

:::info

If any transfer in the batch fail or revert, the whole call will revert.

:::

```solidity
function transferBatch(
  address[] from,
  address[] to,
  uint256[] amount,
  bool[] force,
  bytes[] data
) external nonpayable;
```

Same as [`transfer(...)`](#`transfer) but transfer multiple tokens based on the arrays of `from`, `to`, `amount`.

<blockquote>

**Requirements:**

- `from`, `to`, `amount` lists MUST be of the same length.
- no values in `from` can be the zero address.
- no values in `to` can be the zero address.
- each `amount` tokens MUST be owned by `from`.
- for each transfer, if the caller is not `from`, it MUST be an operator for `from` with access to at least `amount` tokens.

</blockquote>

<blockquote>

**Emitted events:**

- [`Transfer`](#transfer) event **for each token transfer**.

</blockquote>

#### Parameters

| Name     |    Type     | Description                                                                                                                                                                             |
| -------- | :---------: | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `from`   | `address[]` | An array of sending addresses.                                                                                                                                                          |
| `to`     | `address[]` | An array of receiving addresses.                                                                                                                                                        |
| `amount` | `uint256[]` | An array of amount of tokens to transfer for each `from -> to` transfer.                                                                                                                |
| `force`  |  `bool[]`   | For each transfer, when set to `true`, the `to` address CAN be any address. When set to `false`, the `to` address MUST be a contract that supports the LSP1 UniversalReceiver standard. |
| `data`   |  `bytes[]`  | An array of additional data the caller wants included in the emitted event, and sent in the hooks to `from` and `to` addresses.                                                         |

<br/>

### transferOwnership

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#transferownership)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Function signature: `transferOwnership(address)`
- Function selector: `0xf2fde38b`

:::

```solidity
function transferOwnership(address newOwner) external nonpayable;
```

Transfers ownership of the contract to a new account (`newOwner`). Can only be called by the current owner.

#### Parameters

| Name       |   Type    | Description |
| ---------- | :-------: | ----------- |
| `newOwner` | `address` | -           |

<br/>

## Internal Methods

Any method labeled as `internal` serves as utility function within the contract. They can be used when writing solidity contracts that inherit from this contract. These methods can be extended or modified by overriding their internal behavior to suit specific needs.

Internal functions cannot be called externally, whether from other smart contracts, dApp interfaces, or backend services. Their restricted accessibility ensures that they remain exclusively available within the context of the current contract, promoting controlled and encapsulated usage of these internal utilities.

### \_initialize

```solidity
function _initialize(
  string name_,
  string symbol_,
  address newOwner_,
  uint256 lsp4TokenType_,
  bool isNonDivisible_,
  string version_
) internal nonpayable;
```

#### Parameters

| Name              |   Type    | Description |
| ----------------- | :-------: | ----------- |
| `name_`           | `string`  | -           |
| `symbol_`         | `string`  | -           |
| `newOwner_`       | `address` | -           |
| `lsp4TokenType_`  | `uint256` | -           |
| `isNonDivisible_` |  `bool`   | -           |
| `version_`        | `string`  | -           |

<br/>

### \_maxSupply

```solidity
function _maxSupply() internal view returns (uint224);
```

Maximum token supply. Defaults to `type(uint224).max` (2^224^

- 1).

#### Returns

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| `0`  | `uint224` | -           |

<br/>

### \_transferVotingUnits

```solidity
function _transferVotingUnits(
  address from,
  address to,
  uint256 amount
) internal nonpayable;
```

Transfers, mints, or burns voting units. To register a mint, `from` should be zero. To register a burn, `to` should be zero. Total supply of voting units will be adjusted with mints and burns.

#### Parameters

| Name     |   Type    | Description |
| -------- | :-------: | ----------- |
| `from`   | `address` | -           |
| `to`     | `address` | -           |
| `amount` | `uint256` | -           |

<br/>

### \_update

```solidity
function _update(
  address from,
  address to,
  uint256 value,
  bool force,
  bytes data
) internal nonpayable;
```

Move voting power when tokens are transferred.

<blockquote>

**Emitted events:**

- [`DelegateVotesChanged`](#delegatevoteschanged) when voting power is removed from source address
- [`DelegateVotesChanged`](#delegatevoteschanged) when voting power is added to destination address

</blockquote>

#### Parameters

| Name    |   Type    | Description |
| ------- | :-------: | ----------- |
| `from`  | `address` | -           |
| `to`    | `address` | -           |
| `value` | `uint256` | -           |
| `force` |  `bool`   | -           |
| `data`  |  `bytes`  | -           |

<br/>

### \_delegate

```solidity
function _delegate(address delegator, address delegatee) internal nonpayable;
```

Change delegation for `delegator` to `delegatee`.

<blockquote>

**Emitted events:**

- [`DelegateChanged`](#delegatechanged)
- [`DelegateVotesChanged`](#delegatevoteschanged)

</blockquote>

#### Parameters

| Name        |   Type    | Description |
| ----------- | :-------: | ----------- |
| `delegator` | `address` | -           |
| `delegatee` | `address` | -           |

<br/>

### \_useNonce

```solidity
function _useNonce(address owner) internal nonpayable returns (uint256 current);
```

Consumes a nonce. Returns the current value and increments nonce.

#### Parameters

| Name    |   Type    | Description |
| ------- | :-------: | ----------- |
| `owner` | `address` | -           |

#### Returns

| Name      |   Type    | Description |
| --------- | :-------: | ----------- |
| `current` | `uint256` | -           |

<br/>

### \_\_EIP712_init

```solidity
function __EIP712_init(string name, string version) internal nonpayable;
```

Initializes the domain separator and parameter caches. The meaning of `name` and `version` is specified [**in**](https://eips.ethereum.org/EIPS/eip-712#definition-of-domainseparator[EIP) 712]:

- `name`: the user readable name of the signing domain, i.e. the name of the DApp or the protocol.

- `version`: the current major version of the signing domain. NOTE: These parameters cannot be changed except through a xref:learn::upgrading-smart-contracts.adoc[smart contract upgrade].

#### Parameters

| Name      |   Type   | Description |
| --------- | :------: | ----------- |
| `name`    | `string` | -           |
| `version` | `string` | -           |

<br/>

### \_\_EIP712_init_unchained

```solidity
function __EIP712_init_unchained(
  string name,
  string version
) internal nonpayable;
```

#### Parameters

| Name      |   Type   | Description |
| --------- | :------: | ----------- |
| `name`    | `string` | -           |
| `version` | `string` | -           |

<br/>

### \_domainSeparatorV4

```solidity
function _domainSeparatorV4() internal view returns (bytes32);
```

Returns the domain separator for the current chain.

#### Returns

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| `0`  | `bytes32` | -           |

<br/>

### \_hashTypedDataV4

```solidity
function _hashTypedDataV4(bytes32 structHash) internal view returns (bytes32);
```

Given an [**already**](https://eips.ethereum.org/EIPS/eip-712#definition-of-hashstruct[hashed) struct], this function returns the hash of the fully encoded EIP712 message for this domain. This hash can be used together with [`ECDSA-recover`](#ecdsa-recover) to obtain the signer of a message. For example: `solidity bytes32 digest = _hashTypedDataV4(keccak256(abi.encode( keccak256("Mail(address to,string contents)"), mailTo, keccak256(bytes(mailContents)) ))); address signer = ECDSA.recover(digest, signature); `

#### Parameters

| Name         |   Type    | Description |
| ------------ | :-------: | ----------- |
| `structHash` | `bytes32` | -           |

#### Returns

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| `0`  | `bytes32` | -           |

<br/>

### \_EIP712Name

```solidity
function _EIP712Name() internal view returns (string);
```

The name parameter for the EIP712 domain. NOTE: This function reads from storage by default, but can be redefined to return a constant value if gas costs are a concern.

#### Returns

| Name |   Type   | Description |
| ---- | :------: | ----------- |
| `0`  | `string` | -           |

<br/>

### \_EIP712Version

```solidity
function _EIP712Version() internal view returns (string);
```

The version parameter for the EIP712 domain. NOTE: This function reads from storage by default, but can be redefined to return a constant value if gas costs are a concern.

#### Returns

| Name |   Type   | Description |
| ---- | :------: | ----------- |
| `0`  | `string` | -           |

<br/>

### \_EIP712NameHash

```solidity
function _EIP712NameHash() internal view returns (bytes32);
```

The hash of the name parameter for the EIP712 domain. NOTE: In previous versions this function was virtual. In this version you should override `_EIP712Name` instead.

#### Returns

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| `0`  | `bytes32` | -           |

<br/>

### \_EIP712VersionHash

```solidity
function _EIP712VersionHash() internal view returns (bytes32);
```

The hash of the version parameter for the EIP712 domain. NOTE: In previous versions this function was virtual. In this version you should override `_EIP712Version` instead.

#### Returns

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| `0`  | `bytes32` | -           |

<br/>

### \_initialize

```solidity
function _initialize(
  string name_,
  string symbol_,
  address newOwner_,
  uint256 lsp4TokenType_,
  bool isNonDivisible_
) internal nonpayable;
```

#### Parameters

| Name              |   Type    | Description |
| ----------------- | :-------: | ----------- |
| `name_`           | `string`  | -           |
| `symbol_`         | `string`  | -           |
| `newOwner_`       | `address` | -           |
| `lsp4TokenType_`  | `uint256` | -           |
| `isNonDivisible_` |  `bool`   | -           |

<br/>

### \_fallbackLSP17Extendable

:::info

The LSP7 Token contract should not hold any native tokens. Any native tokens received by the contract will be forwarded to the extension address mapped to the selector from `msg.sig`.

:::

```solidity
function _fallbackLSP17Extendable(
  bytes callData
) internal nonpayable returns (bytes);
```

Forwards the call with the received value to an extension mapped to a function selector. Calls [`_getExtensionAndForwardValue`](#_getextensionandforwardvalue) to get the address of the extension mapped to the function selector being called on the account. If there is no extension, the address(0) will be returned. Forwards the value if the extension is payable. Reverts if there is no extension for the function being called. If there is an extension for the function selector being called, it calls the extension with the CALL opcode, passing the [`msg.data`](#msg.data) appended with the 20 bytes of the [`msg.sender`](#msg.sender) and 32 bytes of the [`msg.value`](#msg.value)

#### Parameters

| Name       |  Type   | Description |
| ---------- | :-----: | ----------- |
| `callData` | `bytes` | -           |

#### Returns

| Name |  Type   | Description |
| ---- | :-----: | ----------- |
| `0`  | `bytes` | -           |

<br/>

### \_getExtensionAndForwardValue

```solidity
function _getExtensionAndForwardValue(
  bytes4 functionSelector
) internal view returns (address, bool);
```

Returns the extension address stored under the following data key:

- [`_LSP17_EXTENSION_PREFIX`](#_lsp17_extension_prefix) + `<bytes4>` (Check [LSP2-ERC725YJSONSchema] for encoding the data key).

- If no extension is stored, returns the address(0).

- We do not check that payable bool as in lsp7 standard we will always forward the value to the extension

#### Parameters

| Name               |   Type   | Description |
| ------------------ | :------: | ----------- |
| `functionSelector` | `bytes4` | -           |

#### Returns

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| `0`  | `address` | -           |
| `1`  |  `bool`   | -           |

<br/>

### \_updateOperator

```solidity
function _updateOperator(
  address tokenOwner,
  address operator,
  uint256 allowance,
  bool notified,
  bytes operatorNotificationData
) internal nonpayable;
```

Changes token `amount` the `operator` has access to from `tokenOwner` tokens. If the amount is zero the operator is removed from the list of operators, otherwise he is added to the list of operators. If the amount is zero then the operator is being revoked, otherwise the operator amount is being modified.

<blockquote>

**Requirements:**

- `operator` cannot be the zero address.
- `operator` cannot be the same address as `tokenOwner`.

</blockquote>

<blockquote>

**Emitted events:**

- [`OperatorRevoked`](#operatorrevoked) event when operator's allowance is set to `0`.
- [`OperatorAuthorizationChanged`](#operatorauthorizationchanged) event when operator's allowance is set to any other amount.

</blockquote>

#### Parameters

| Name                       |   Type    | Description                                                                             |
| -------------------------- | :-------: | --------------------------------------------------------------------------------------- |
| `tokenOwner`               | `address` | The address that will give `operator` an allowance for on its balance.                  |
| `operator`                 | `address` | The address to grant an allowance to spend.                                             |
| `allowance`                | `uint256` | The maximum amount of token that `operator` can spend from the `tokenOwner`'s balance.  |
| `notified`                 |  `bool`   | Boolean indicating whether the operator has been notified about the change of allowance |
| `operatorNotificationData` |  `bytes`  | The data to send to the universalReceiver function of the operator in case of notifying |

<br/>

### \_mint

:::info

Any logic in the:

- [`_beforeTokenTransfer`](#_beforetokentransfer) function will run before updating the balances.
- [`_afterTokenTransfer`](#_aftertokentransfer) function will run after updating the balances, **but before notifying the recipient via LSP1**.

:::

```solidity
function _mint(
  address to,
  uint256 amount,
  bool force,
  bytes data
) internal nonpayable;
```

Mints `amount` of tokens and transfers it to `to`.

<blockquote>

**Requirements:**

- `to` cannot be the zero address.

</blockquote>

<blockquote>

**Emitted events:**

- [`Transfer`](#transfer) event with `address(0)` as `from`.

</blockquote>

#### Parameters

| Name     |   Type    | Description                                                                                                                            |
| -------- | :-------: | -------------------------------------------------------------------------------------------------------------------------------------- |
| `to`     | `address` | The address to mint tokens for.                                                                                                        |
| `amount` | `uint256` | The amount of tokens to mint.                                                                                                          |
| `force`  |  `bool`   | A boolean that describe if transfer to a `to` address that does not support LSP1 is allowed or not.                                    |
| `data`   |  `bytes`  | Additional data the caller wants included in the emitted [`Transfer`](#transfer) event, and sent in the LSP1 hook to the `to` address. |

<br/>

### \_burn

:::info

Any logic in the:

- [`_beforeTokenTransfer`](#_beforetokentransfer) function will run before updating the balances.
- [`_afterTokenTransfer`](#_aftertokentransfer) function will run after updating the balances, **but before notifying the sender via LSP1**.

:::

:::tip Hint

In dApps, you can know which address is burning tokens by listening for the `Transfer` event and filter with the zero address as `to`.

:::

```solidity
function _burn(address from, uint256 amount, bytes data) internal nonpayable;
```

Burns (= destroys) `amount` of tokens, decrease the `from` balance. This is done by sending them to the zero address. Both the sender and recipient will be notified of the token transfer through the LSP1 [`universalReceiver`](#universalreceiver) function, if they are contracts that support the LSP1 interface. Their `universalReceiver` function will receive all the parameters in the calldata packed encoded.

<blockquote>

**Requirements:**

- `from` cannot be the zero address.
- `from` must have at least `amount` tokens.
- If the caller is not `from`, it must be an operator for `from` with access to at least `amount` tokens.

</blockquote>

<blockquote>

**Emitted events:**

- [`Transfer`](#transfer) event with `address(0)` as the `to` address

</blockquote>

#### Parameters

| Name     |   Type    | Description                                                                                                               |
| -------- | :-------: | ------------------------------------------------------------------------------------------------------------------------- |
| `from`   | `address` | The address to burn tokens from its balance.                                                                              |
| `amount` | `uint256` | The amount of tokens to burn.                                                                                             |
| `data`   |  `bytes`  | Additional data the caller wants included in the emitted event, and sent in the LSP1 hook to the `from` and `to` address. |

<br/>

### \_spendAllowance

```solidity
function _spendAllowance(
  address operator,
  address tokenOwner,
  uint256 amountToSpend
) internal nonpayable;
```

Spend `amountToSpend` from the `operator`'s authorized on behalf of the `tokenOwner`.

<blockquote>

**Requirements:**

- The `amountToSpend` MUST be at least the allowance granted to `operator` (accessible via [``authorizedAmountFor`](#`authorizedamountfor)`)
- `operator` cannot be the zero address.
- `operator` cannot be the same address as `tokenOwner`.

</blockquote>

<blockquote>

**Emitted events:**

- [`OperatorRevoked`](#operatorrevoked) event when operator's allowance is set to `0`.
- [`OperatorAuthorizationChanged`](#operatorauthorizationchanged) event when operator's allowance is set to any other amount.

</blockquote>

#### Parameters

| Name            |   Type    | Description                                                         |
| --------------- | :-------: | ------------------------------------------------------------------- |
| `operator`      | `address` | The address of the operator to decrease the allowance of.           |
| `tokenOwner`    | `address` | The address that granted an allowance on its balance to `operator`. |
| `amountToSpend` | `uint256` | The amount of tokens to subtract in allowance of `operator`.        |

<br/>

### \_transfer

:::info

Any logic in the:

- [`_beforeTokenTransfer`](#_beforetokentransfer) function will run before updating the balances.
- [`_afterTokenTransfer`](#_aftertokentransfer) function will run after updating the balances, **but before notifying the sender/recipient via LSP1**.

:::

```solidity
function _transfer(
  address from,
  address to,
  uint256 amount,
  bool force,
  bytes data
) internal nonpayable;
```

Transfer tokens from `from` to `to` by decreasing the balance of `from` by `-amount` and increasing the balance of `to` by `+amount`. Both the sender and recipient will be notified of the token transfer through the LSP1 [`universalReceiver`](#universalreceiver) function, if they are contracts that support the LSP1 interface. Their `universalReceiver` function will receive all the parameters in the calldata packed encoded.

<blockquote>

**Requirements:**

- `from` cannot be the zero address.
- `to` cannot be the zero address.
- `from` must have at least `amount` of tokens.

</blockquote>

<blockquote>

**Emitted events:**

- [`Transfer`](#transfer) event.

</blockquote>

#### Parameters

| Name     |   Type    | Description                                                                                                               |
| -------- | :-------: | ------------------------------------------------------------------------------------------------------------------------- |
| `from`   | `address` | The address to decrease the balance.                                                                                      |
| `to`     | `address` | The address to increase the balance.                                                                                      |
| `amount` | `uint256` | The amount of tokens to transfer from `from` to `to`.                                                                     |
| `force`  |  `bool`   | A boolean that describe if transfer to a `to` address that does not support LSP1 is allowed or not.                       |
| `data`   |  `bytes`  | Additional data the caller wants included in the emitted event, and sent in the LSP1 hook to the `from` and `to` address. |

<br/>

### \_beforeTokenTransfer

```solidity
function _beforeTokenTransfer(
  address from,
  address to,
  uint256 amount,
  bool force,
  bytes data
) internal nonpayable;
```

Hook that is called before any token transfer, including minting and burning. Allows to run custom logic before updating balances and notifying sender/recipient by overriding this function.

#### Parameters

| Name     |   Type    | Description                                                                                         |
| -------- | :-------: | --------------------------------------------------------------------------------------------------- |
| `from`   | `address` | The sender address                                                                                  |
| `to`     | `address` | The recipient address                                                                               |
| `amount` | `uint256` | The amount of token to transfer                                                                     |
| `force`  |  `bool`   | A boolean that describe if transfer to a `to` address that does not support LSP1 is allowed or not. |
| `data`   |  `bytes`  | The data sent alongside the transfer                                                                |

<br/>

### \_afterTokenTransfer

```solidity
function _afterTokenTransfer(
  address from,
  address to,
  uint256 amount,
  bool force,
  bytes data
) internal nonpayable;
```

Hook that is called after any token transfer, including minting and burning. Allows to run custom logic after updating balances, but **before notifying sender/recipient** by overriding this function.

#### Parameters

| Name     |   Type    | Description                                                                                         |
| -------- | :-------: | --------------------------------------------------------------------------------------------------- |
| `from`   | `address` | The sender address                                                                                  |
| `to`     | `address` | The recipient address                                                                               |
| `amount` | `uint256` | The amount of token to transfer                                                                     |
| `force`  |  `bool`   | A boolean that describe if transfer to a `to` address that does not support LSP1 is allowed or not. |
| `data`   |  `bytes`  | The data sent alongside the transfer                                                                |

<br/>

### \_notifyTokenOperator

```solidity
function _notifyTokenOperator(
  address operator,
  bytes lsp1Data
) internal nonpayable;
```

Attempt to notify the operator `operator` about the `amount` tokens being authorized with. This is done by calling its [`universalReceiver`](#universalreceiver) function with the `_TYPEID_LSP7_TOKENOPERATOR` as typeId, if `operator` is a contract that supports the LSP1 interface. If `operator` is an EOA or a contract that does not support the LSP1 interface, nothing will happen and no notification will be sent.

#### Parameters

| Name       |   Type    | Description                                                                    |
| ---------- | :-------: | ------------------------------------------------------------------------------ |
| `operator` | `address` | The address to call the [`universalReceiver`](#universalreceiver) function on. |
| `lsp1Data` |  `bytes`  | the data to be sent to the `operator` address in the `universalReceiver` call. |

<br/>

### \_notifyTokenSender

```solidity
function _notifyTokenSender(address from, bytes lsp1Data) internal nonpayable;
```

Attempt to notify the token sender `from` about the `amount` of tokens being transferred. This is done by calling its [`universalReceiver`](#universalreceiver) function with the `_TYPEID_LSP7_TOKENSSENDER` as typeId, if `from` is a contract that supports the LSP1 interface. If `from` is an EOA or a contract that does not support the LSP1 interface, nothing will happen and no notification will be sent.

#### Parameters

| Name       |   Type    | Description                                                                    |
| ---------- | :-------: | ------------------------------------------------------------------------------ |
| `from`     | `address` | The address to call the [`universalReceiver`](#universalreceiver) function on. |
| `lsp1Data` |  `bytes`  | the data to be sent to the `from` address in the `universalReceiver` call.     |

<br/>

### \_notifyTokenReceiver

```solidity
function _notifyTokenReceiver(
  address to,
  bool force,
  bytes lsp1Data
) internal nonpayable;
```

Attempt to notify the token receiver `to` about the `amount` tokens being received. This is done by calling its [`universalReceiver`](#universalreceiver) function with the `_TYPEID_LSP7_TOKENSRECIPIENT` as typeId, if `to` is a contract that supports the LSP1 interface. If `to` is is an EOA or a contract that does not support the LSP1 interface, the behaviour will depend on the `force` boolean flag.

- if `force` is set to `true`, nothing will happen and no notification will be sent.

- if `force` is set to `false, the transaction will revert.

#### Parameters

| Name       |   Type    | Description                                                                                         |
| ---------- | :-------: | --------------------------------------------------------------------------------------------------- |
| `to`       | `address` | The address to call the [`universalReceiver`](#universalreceiver) function on.                      |
| `force`    |  `bool`   | A boolean that describe if transfer to a `to` address that does not support LSP1 is allowed or not. |
| `lsp1Data` |  `bytes`  | The data to be sent to the `to` address in the `universalReceiver(...)` call.                       |

<br/>

### \_supportsInterfaceInERC165Extension

```solidity
function _supportsInterfaceInERC165Extension(
  bytes4 interfaceId
) internal view returns (bool);
```

Returns whether the interfaceId being checked is supported in the extension of the [`supportsInterface`](#supportsinterface) selector. To be used by extendable contracts wishing to extend the ERC165 interfaceIds originally supported by reading whether the interfaceId queried is supported in the `supportsInterface` extension if the extension is set, if not it returns false.

#### Parameters

| Name          |   Type   | Description |
| ------------- | :------: | ----------- |
| `interfaceId` | `bytes4` | -           |

#### Returns

| Name |  Type  | Description |
| ---- | :----: | ----------- |
| `0`  | `bool` | -           |

<br/>

### \_initialize

```solidity
function _initialize(
  string name_,
  string symbol_,
  address initialOwner_,
  uint256 lsp4TokenType_
) internal nonpayable;
```

_Initializing a digital asset `name_` with the `symbol_` symbol._

#### Parameters

| Name             |   Type    | Description                                                                                         |
| ---------------- | :-------: | --------------------------------------------------------------------------------------------------- |
| `name_`          | `string`  | The name of the token                                                                               |
| `symbol_`        | `string`  | The symbol of the token                                                                             |
| `initialOwner_`  | `address` | The owner of the token contract                                                                     |
| `lsp4TokenType_` | `uint256` | The type of token this digital asset contract represents (`1` = Token, `2` = NFT, `3` = Collection) |

<br/>

### \_setData

```solidity
function _setData(bytes32 dataKey, bytes dataValue) internal nonpayable;
```

The ERC725Y data keys `LSP4TokenName` and `LSP4TokenSymbol` cannot be changed via this function once the digital asset contract has been deployed.

#### Parameters

| Name        |   Type    | Description |
| ----------- | :-------: | ----------- |
| `dataKey`   | `bytes32` | -           |
| `dataValue` |  `bytes`  | -           |

<br/>

### \_initialize

```solidity
function _initialize(address initialOwner) internal nonpayable;
```

Internal function to initialize the contract with the provided `initialOwner` as the contract [`owner`](#owner).

<blockquote>

**Requirements:**

- `initialOwner` CANNOT be the zero address.

</blockquote>

#### Parameters

| Name           |   Type    | Description                |
| -------------- | :-------: | -------------------------- |
| `initialOwner` | `address` | the owner of the contract. |

<br/>

### \_getData

```solidity
function _getData(bytes32 dataKey) internal view returns (bytes dataValue);
```

Read the value stored under a specific `dataKey` inside the underlying ERC725Y storage, represented as a mapping of `bytes32` data keys mapped to their `bytes` data values. `solidity mapping(bytes32 => bytes) _store `

#### Parameters

| Name      |   Type    | Description                                                             |
| --------- | :-------: | ----------------------------------------------------------------------- |
| `dataKey` | `bytes32` | A bytes32 data key to read the associated `bytes` value from the store. |

#### Returns

| Name        |  Type   | Description                                                                   |
| ----------- | :-----: | ----------------------------------------------------------------------------- |
| `dataValue` | `bytes` | The `bytes` value associated with the given `dataKey` in the ERC725Y storage. |

<br/>

### \_setDataBatch

```solidity
function _setDataBatch(
  bytes32[] dataKeys,
  bytes[] dataValues
) internal nonpayable;
```

Write a set of `dataValues` to the underlying ERC725Y storage for each associated `dataKeys`. The ERC725Y storage is represented as a mapping of `bytes32` data keys mapped to their `bytes` data values. `solidity mapping(bytes32 => bytes) _store `

<blockquote>

**Emitted events:**

- [`DataChanged`](#datachanged) event emitted for each successful data key-value pairs set.

</blockquote>

#### Parameters

| Name         |    Type     | Description                                                                        |
| ------------ | :---------: | ---------------------------------------------------------------------------------- |
| `dataKeys`   | `bytes32[]` | A bytes32 array of data keys to write the associated `bytes` value to the store.   |
| `dataValues` |  `bytes[]`  | The `bytes` values to associate with each given `dataKeys` in the ERC725Y storage. |

<br/>

### \_\_ERC165_init

```solidity
function __ERC165_init() internal nonpayable;
```

<br/>

### \_\_ERC165_init_unchained

```solidity
function __ERC165_init_unchained() internal nonpayable;
```

<br/>

### \_\_Ownable_init

```solidity
function __Ownable_init() internal nonpayable;
```

Initializes the contract setting the deployer as the initial owner.

<br/>

### \_\_Ownable_init_unchained

```solidity
function __Ownable_init_unchained() internal nonpayable;
```

<br/>

### \_checkOwner

```solidity
function _checkOwner() internal view;
```

Throws if the sender is not the owner.

<br/>

### \_transferOwnership

```solidity
function _transferOwnership(address newOwner) internal nonpayable;
```

Transfers ownership of the contract to a new account (`newOwner`). Internal function without access restriction.

#### Parameters

| Name       |   Type    | Description |
| ---------- | :-------: | ----------- |
| `newOwner` | `address` | -           |

<br/>

### \_\_Context_init

```solidity
function __Context_init() internal nonpayable;
```

<br/>

### \_\_Context_init_unchained

```solidity
function __Context_init_unchained() internal nonpayable;
```

<br/>

### \_msgSender

```solidity
function _msgSender() internal view returns (address);
```

#### Returns

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| `0`  | `address` | -           |

<br/>

### \_msgData

```solidity
function _msgData() internal view returns (bytes);
```

#### Returns

| Name |  Type   | Description |
| ---- | :-----: | ----------- |
| `0`  | `bytes` | -           |

<br/>

### \_contextSuffixLength

```solidity
function _contextSuffixLength() internal view returns (uint256);
```

#### Returns

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| `0`  | `uint256` | -           |

<br/>

### \_disableInitializers

```solidity
function _disableInitializers() internal nonpayable;
```

Locks the contract, preventing any future reinitialization. This cannot be part of an initializer call. Calling this in the constructor of a contract will prevent that contract from being initialized or reinitialized to any version. It is recommended to use this to lock implementation contracts that are designed to be called through proxies. Emits an [`Initialized`](#initialized) event the first time it is successfully executed.

<br/>

### \_getInitializedVersion

```solidity
function _getInitializedVersion() internal view returns (uint8);
```

Returns the highest version that has been initialized. See [`reinitializer`](#reinitializer).

#### Returns

| Name |  Type   | Description |
| ---- | :-----: | ----------- |
| `0`  | `uint8` | -           |

<br/>

### \_isInitializing

```solidity
function _isInitializing() internal view returns (bool);
```

Returns `true` if the contract is currently initializing. See [`onlyInitializing`](#onlyinitializing).

#### Returns

| Name |  Type  | Description |
| ---- | :----: | ----------- |
| `0`  | `bool` | -           |

<br/>

## Events

### DataChanged

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#datachanged)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Event signature: `DataChanged(bytes32,bytes)`
- Event topic hash: `0xece574603820d07bc9b91f2a932baadf4628aabcb8afba49776529c14a6104b2`

:::

```solidity
event DataChanged(bytes32 indexed dataKey, bytes dataValue);
```

_The following data key/value pair has been changed in the ERC725Y storage: Data key: `dataKey`, data value: `dataValue`._

Emitted when data at a specific `dataKey` was changed to a new value `dataValue`.

#### Parameters

| Name                    |   Type    | Description                                  |
| ----------------------- | :-------: | -------------------------------------------- |
| `dataKey` **`indexed`** | `bytes32` | The data key for which a bytes value is set. |
| `dataValue`             |  `bytes`  | The value to set for the given data key.     |

<br/>

### DelegateChanged

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#delegatechanged)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Event signature: `DelegateChanged(address,address,address)`
- Event topic hash: `0x3134e8a2e6d97e929a7e54011ea5485d7d196dd5f0ba4d4ef95803e8e3fc257f`

:::

```solidity
event DelegateChanged(
  address indexed delegator,
  address indexed fromDelegate,
  address indexed toDelegate
);
```

Emitted when an account changes their delegate.

#### Parameters

| Name                         |   Type    | Description |
| ---------------------------- | :-------: | ----------- |
| `delegator` **`indexed`**    | `address` | -           |
| `fromDelegate` **`indexed`** | `address` | -           |
| `toDelegate` **`indexed`**   | `address` | -           |

<br/>

### DelegateVotesChanged

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#delegatevoteschanged)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Event signature: `DelegateVotesChanged(address,uint256,uint256)`
- Event topic hash: `0xdec2bacdd2f05b59de34da9b523dff8be42e5e38e818c82fdb0bae774387a724`

:::

```solidity
event DelegateVotesChanged(
  address indexed delegate,
  uint256 previousBalance,
  uint256 newBalance
);
```

Emitted when a token transfer or delegate change results in changes to a delegate's number of votes.

#### Parameters

| Name                     |   Type    | Description |
| ------------------------ | :-------: | ----------- |
| `delegate` **`indexed`** | `address` | -           |
| `previousBalance`        | `uint256` | -           |
| `newBalance`             | `uint256` | -           |

<br/>

### EIP712DomainChanged

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#eip712domainchanged)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Event signature: `EIP712DomainChanged()`
- Event topic hash: `0x0a6387c9ea3628b88a633bb4f3b151770f70085117a15f9bf3787cda53f13d31`

:::

```solidity
event EIP712DomainChanged();
```

MAY be emitted to signal that the domain could have changed.

<br/>

### Initialized

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#initialized)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Event signature: `Initialized(uint8)`
- Event topic hash: `0x7f26b83ff96e1f2b6a682f133852f6798a09c465da95921460cefb3847402498`

:::

```solidity
event Initialized(uint8 version);
```

Triggered when the contract has been initialized or reinitialized.

#### Parameters

| Name      |  Type   | Description |
| --------- | :-----: | ----------- |
| `version` | `uint8` | -           |

<br/>

### OperatorAuthorizationChanged

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#operatorauthorizationchanged)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Event signature: `OperatorAuthorizationChanged(address,address,uint256,bytes)`
- Event topic hash: `0xf772a43bfdf4729b196e3fb54a818b91a2ca6c49d10b2e16278752f9f515c25d`

:::

```solidity
event OperatorAuthorizationChanged(
  address indexed operator,
  address indexed tokenOwner,
  uint256 indexed amount,
  bytes operatorNotificationData
);
```

Emitted when `tokenOwner` enables `operator` for `amount` tokens.

#### Parameters

| Name                       |   Type    | Description                                                             |
| -------------------------- | :-------: | ----------------------------------------------------------------------- |
| `operator` **`indexed`**   | `address` | The address authorized as an operator                                   |
| `tokenOwner` **`indexed`** | `address` | The token owner                                                         |
| `amount` **`indexed`**     | `uint256` | The amount of tokens `operator` address has access to from `tokenOwner` |
| `operatorNotificationData` |  `bytes`  | The data to notify the operator about via LSP1.                         |

<br/>

### OperatorRevoked

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#operatorrevoked)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Event signature: `OperatorRevoked(address,address,bool,bytes)`
- Event topic hash: `0x0ebf5762d8855cbe012d2ca42fb33a81175e17c8a8751f8859931ba453bd4167`

:::

```solidity
event OperatorRevoked(
  address indexed operator,
  address indexed tokenOwner,
  bool indexed notified,
  bytes operatorNotificationData
);
```

Emitted when `tokenOwner` disables `operator` for `amount` tokens and set its [`authorizedAmountFor(...)`](#`authorizedamountfor) to `0`.

#### Parameters

| Name                       |   Type    | Description                                                   |
| -------------------------- | :-------: | ------------------------------------------------------------- |
| `operator` **`indexed`**   | `address` | The address revoked from operating                            |
| `tokenOwner` **`indexed`** | `address` | The token owner                                               |
| `notified` **`indexed`**   |  `bool`   | Bool indicating whether the operator has been notified or not |
| `operatorNotificationData` |  `bytes`  | The data to notify the operator about via LSP1.               |

<br/>

### OwnershipTransferred

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#ownershiptransferred)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Event signature: `OwnershipTransferred(address,address)`
- Event topic hash: `0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0`

:::

```solidity
event OwnershipTransferred(
  address indexed previousOwner,
  address indexed newOwner
);
```

#### Parameters

| Name                          |   Type    | Description |
| ----------------------------- | :-------: | ----------- |
| `previousOwner` **`indexed`** | `address` | -           |
| `newOwner` **`indexed`**      | `address` | -           |

<br/>

### Transfer

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#transfer)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Event signature: `Transfer(address,address,address,uint256,bool,bytes)`
- Event topic hash: `0x3997e418d2cef0b3b0e907b1e39605c3f7d32dbd061e82ea5b4a770d46a160a6`

:::

```solidity
event Transfer(
  address indexed operator,
  address indexed from,
  address indexed to,
  uint256 amount,
  bool force,
  bytes data
);
```

Emitted when the `from` transferred successfully `amount` of tokens to `to`.

#### Parameters

| Name                     |   Type    | Description                                                                                                                  |
| ------------------------ | :-------: | ---------------------------------------------------------------------------------------------------------------------------- |
| `operator` **`indexed`** | `address` | The address of the operator that executed the transfer.                                                                      |
| `from` **`indexed`**     | `address` | The address which tokens were sent from (balance decreased by `-amount`).                                                    |
| `to` **`indexed`**       | `address` | The address that received the tokens (balance increased by `+amount`).                                                       |
| `amount`                 | `uint256` | The amount of tokens transferred.                                                                                            |
| `force`                  |  `bool`   | if the transferred enforced the `to` recipient address to be a contract that implements the LSP1 standard or not.            |
| `data`                   |  `bytes`  | Any additional data included by the caller during the transfer, and sent in the LSP1 hooks to the `from` and `to` addresses. |

<br/>

## Errors

### ERC725Y_DataKeysValuesEmptyArray

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#erc725y_datakeysvaluesemptyarray)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Error signature: `ERC725Y_DataKeysValuesEmptyArray()`
- Error hash: `0x97da5f95`

:::

```solidity
error ERC725Y_DataKeysValuesEmptyArray();
```

Reverts when one of the array parameter provided to [`setDataBatch`](#setdatabatch) function is an empty array.

<br/>

### ERC725Y_DataKeysValuesLengthMismatch

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#erc725y_datakeysvalueslengthmismatch)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Error signature: `ERC725Y_DataKeysValuesLengthMismatch()`
- Error hash: `0x3bcc8979`

:::

```solidity
error ERC725Y_DataKeysValuesLengthMismatch();
```

Reverts when there is not the same number of elements in the `datakeys` and `dataValues` array parameters provided when calling the [`setDataBatch`](#setdatabatch) function.

<br/>

### ERC725Y_MsgValueDisallowed

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#erc725y_msgvaluedisallowed)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Error signature: `ERC725Y_MsgValueDisallowed()`
- Error hash: `0xf36ba737`

:::

```solidity
error ERC725Y_MsgValueDisallowed();
```

Reverts when sending value to the [`setData`](#setdata) or [`setDataBatch`](#setdatabatch) function.

<br/>

### InvalidExtensionAddress

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#invalidextensionaddress)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Error signature: `InvalidExtensionAddress(bytes)`
- Error hash: `0x42bfe79f`

:::

```solidity
error InvalidExtensionAddress(bytes storedData);
```

reverts when the bytes retrieved from the LSP17 data key is not a valid address (not 20 bytes)

#### Parameters

| Name         |  Type   | Description |
| ------------ | :-----: | ----------- |
| `storedData` | `bytes` | -           |

<br/>

### InvalidFunctionSelector

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#invalidfunctionselector)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Error signature: `InvalidFunctionSelector(bytes)`
- Error hash: `0xe5099ee3`

:::

```solidity
error InvalidFunctionSelector(bytes data);
```

reverts when the contract is called with a function selector not valid (less than 4 bytes of data)

#### Parameters

| Name   |  Type   | Description |
| ------ | :-----: | ----------- |
| `data` | `bytes` | -           |

<br/>

### LSP4TokenNameNotEditable

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#lsp4tokennamenoteditable)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Error signature: `LSP4TokenNameNotEditable()`
- Error hash: `0x85c169bd`

:::

```solidity
error LSP4TokenNameNotEditable();
```

Reverts when trying to edit the data key `LSP4TokenName` after the digital asset contract has been deployed / initialized. The `LSP4TokenName` data key is located inside the ERC725Y data key-value store of the digital asset contract. It can be set only once inside the constructor/initializer when the digital asset contract is being deployed / initialized.

<br/>

### LSP4TokenSymbolNotEditable

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#lsp4tokensymbolnoteditable)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Error signature: `LSP4TokenSymbolNotEditable()`
- Error hash: `0x76755b38`

:::

```solidity
error LSP4TokenSymbolNotEditable();
```

Reverts when trying to edit the data key `LSP4TokenSymbol` after the digital asset contract has been deployed / initialized. The `LSP4TokenSymbol` data key is located inside the ERC725Y data key-value store of the digital asset contract. It can be set only once inside the constructor/initializer when the digital asset contract is being deployed / initialized.

<br/>

### LSP4TokenTypeNotEditable

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#lsp4tokentypenoteditable)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Error signature: `LSP4TokenTypeNotEditable()`
- Error hash: `0x4ef6d7fb`

:::

```solidity
error LSP4TokenTypeNotEditable();
```

Reverts when trying to edit the data key `LSP4TokenType` after the digital asset contract has been deployed / initialized. The `LSP4TokenType` data key is located inside the ERC725Y data key-value store of the digital asset contract. It can be set only once inside the constructor / initializer when the digital asset contract is being deployed / initialized.

<br/>

### LSP7AmountExceedsAuthorizedAmount

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#lsp7amountexceedsauthorizedamount)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Error signature: `LSP7AmountExceedsAuthorizedAmount(address,uint256,address,uint256)`
- Error hash: `0xf3a6b691`

:::

```solidity
error LSP7AmountExceedsAuthorizedAmount(
  address tokenOwner,
  uint256 authorizedAmount,
  address operator,
  uint256 amount
);
```

reverts when `operator` of `tokenOwner` send an `amount` of tokens larger than the `authorizedAmount`.

#### Parameters

| Name               |   Type    | Description |
| ------------------ | :-------: | ----------- |
| `tokenOwner`       | `address` | -           |
| `authorizedAmount` | `uint256` | -           |
| `operator`         | `address` | -           |
| `amount`           | `uint256` | -           |

<br/>

### LSP7AmountExceedsBalance

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#lsp7amountexceedsbalance)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Error signature: `LSP7AmountExceedsBalance(uint256,address,uint256)`
- Error hash: `0x08d47949`

:::

```solidity
error LSP7AmountExceedsBalance(
  uint256 balance,
  address tokenOwner,
  uint256 amount
);
```

reverts when sending an `amount` of tokens larger than the current `balance` of the `tokenOwner`.

#### Parameters

| Name         |   Type    | Description |
| ------------ | :-------: | ----------- |
| `balance`    | `uint256` | -           |
| `tokenOwner` | `address` | -           |
| `amount`     | `uint256` | -           |

<br/>

### LSP7BatchCallFailed

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#lsp7batchcallfailed)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Error signature: `LSP7BatchCallFailed(uint256)`
- Error hash: `0xb774c284`

:::

```solidity
error LSP7BatchCallFailed(uint256 callIndex);
```

_Batch call failed._

Reverts when a batch call failed.

#### Parameters

| Name        |   Type    | Description |
| ----------- | :-------: | ----------- |
| `callIndex` | `uint256` | -           |

<br/>

### LSP7CannotSendWithAddressZero

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#lsp7cannotsendwithaddresszero)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Error signature: `LSP7CannotSendWithAddressZero()`
- Error hash: `0xd2d5ec30`

:::

```solidity
error LSP7CannotSendWithAddressZero();
```

reverts when trying to:

- mint tokens to the zero address.

- burn tokens from the zero address.

- transfer tokens from or to the zero address.

<br/>

### LSP7CannotUseAddressZeroAsOperator

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#lsp7cannotuseaddresszeroasoperator)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Error signature: `LSP7CannotUseAddressZeroAsOperator()`
- Error hash: `0x6355e766`

:::

```solidity
error LSP7CannotUseAddressZeroAsOperator();
```

reverts when trying to set the zero address as an operator.

<br/>

### LSP7DecreaseAllowanceNotAuthorized

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#lsp7decreaseallowancenotauthorized)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Error signature: `LSP7DecreaseAllowanceNotAuthorized(address,address,address)`
- Error hash: `0x98ce2945`

:::

```solidity
error LSP7DecreaseAllowanceNotAuthorized(
  address caller,
  address tokenOwner,
  address operator
);
```

Reverts when the call to decrease allowance is not authorized.

#### Parameters

| Name         |   Type    | Description |
| ------------ | :-------: | ----------- |
| `caller`     | `address` | -           |
| `tokenOwner` | `address` | -           |
| `operator`   | `address` | -           |

<br/>

### LSP7DecreasedAllowanceBelowZero

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#lsp7decreasedallowancebelowzero)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Error signature: `LSP7DecreasedAllowanceBelowZero()`
- Error hash: `0x0ef76c35`

:::

```solidity
error LSP7DecreasedAllowanceBelowZero();
```

Reverts when trying to decrease an operator's allowance to more than its current allowance.

<br/>

### LSP7InvalidTransferBatch

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#lsp7invalidtransferbatch)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Error signature: `LSP7InvalidTransferBatch()`
- Error hash: `0x263eee8d`

:::

```solidity
error LSP7InvalidTransferBatch();
```

reverts when the array parameters used in [`transferBatch`](#transferbatch) have different lengths.

<br/>

### LSP7NotifyTokenReceiverContractMissingLSP1Interface

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#lsp7notifytokenreceivercontractmissinglsp1interface)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Error signature: `LSP7NotifyTokenReceiverContractMissingLSP1Interface(address)`
- Error hash: `0xa608fbb6`

:::

```solidity
error LSP7NotifyTokenReceiverContractMissingLSP1Interface(
  address tokenReceiver
);
```

reverts if the `tokenReceiver` does not implement LSP1 when minting or transferring tokens with `bool force` set as `false`.

#### Parameters

| Name            |   Type    | Description |
| --------------- | :-------: | ----------- |
| `tokenReceiver` | `address` | -           |

<br/>

### LSP7NotifyTokenReceiverIsEOA

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#lsp7notifytokenreceiveriseoa)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Error signature: `LSP7NotifyTokenReceiverIsEOA(address)`
- Error hash: `0x26c247f4`

:::

```solidity
error LSP7NotifyTokenReceiverIsEOA(address tokenReceiver);
```

reverts if the `tokenReceiver` is an EOA when minting or transferring tokens with `bool force` set as `false`.

#### Parameters

| Name            |   Type    | Description |
| --------------- | :-------: | ----------- |
| `tokenReceiver` | `address` | -           |

<br/>

### LSP7RevokeOperatorNotAuthorized

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#lsp7revokeoperatornotauthorized)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Error signature: `LSP7RevokeOperatorNotAuthorized(address,address,address)`
- Error hash: `0x1a525b32`

:::

```solidity
error LSP7RevokeOperatorNotAuthorized(
  address caller,
  address tokenOwner,
  address operator
);
```

Reverts when the call to revoke operator is not authorized.

#### Parameters

| Name         |   Type    | Description |
| ------------ | :-------: | ----------- |
| `caller`     | `address` | -           |
| `tokenOwner` | `address` | -           |
| `operator`   | `address` | -           |

<br/>

### LSP7TokenContractCannotHoldValue

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#lsp7tokencontractcannotholdvalue)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Error signature: `LSP7TokenContractCannotHoldValue()`
- Error hash: `0x388f5adc`

:::

```solidity
error LSP7TokenContractCannotHoldValue();
```

_LSP7 contract cannot receive native tokens._

Error occurs when sending native tokens to the LSP7 contract without sending any data. E.g. Sending value without passing a bytes4 function selector to call a LSP17 Extension.

<br/>

### LSP7TokenOwnerCannotBeOperator

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#lsp7tokenownercannotbeoperator)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Error signature: `LSP7TokenOwnerCannotBeOperator()`
- Error hash: `0xdab75047`

:::

```solidity
error LSP7TokenOwnerCannotBeOperator();
```

reverts when trying to authorize or revoke the token's owner as an operator.

<br/>

### LSP7VotesBrokenClockMode

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#lsp7votesbrokenclockmode)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Error signature: `LSP7VotesBrokenClockMode()`
- Error hash: `0x631ceb64`

:::

```solidity
error LSP7VotesBrokenClockMode();
```

<br/>

### LSP7VotesExceededSafeSupply

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#lsp7votesexceededsafesupply)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Error signature: `LSP7VotesExceededSafeSupply(uint256,uint256)`
- Error hash: `0xdac920f1`

:::

```solidity
error LSP7VotesExceededSafeSupply(uint256 supply, uint256 cap);
```

Reverts when the total supply of tokens is greater than the token supply cap.

#### Parameters

| Name     |   Type    | Description |
| -------- | :-------: | ----------- |
| `supply` | `uint256` | -           |
| `cap`    | `uint256` | -           |

<br/>

### LSP7VotesFutureLookup

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#lsp7votesfuturelookup)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Error signature: `LSP7VotesFutureLookup(uint256)`
- Error hash: `0x824ef7b7`

:::

```solidity
error LSP7VotesFutureLookup(uint256 timepoint);
```

Reverts when attempting to lookup a previous votes or total supply for a timepoint in the future.

#### Parameters

| Name        |   Type    | Description |
| ----------- | :-------: | ----------- |
| `timepoint` | `uint256` | -           |

<br/>

### LSP7VotesInvalidNonce

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#lsp7votesinvalidnonce)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Error signature: `LSP7VotesInvalidNonce(address,uint256)`
- Error hash: `0x308d5651`

:::

```solidity
error LSP7VotesInvalidNonce(address signer, uint256 nonce);
```

Reverts when the `nonce` for `signer` is invalid.

#### Parameters

| Name     |   Type    | Description |
| -------- | :-------: | ----------- |
| `signer` | `address` | -           |
| `nonce`  | `uint256` | -           |

<br/>

### LSP7VotesSignatureExpired

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#lsp7votessignatureexpired)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Error signature: `LSP7VotesSignatureExpired(uint256)`
- Error hash: `0x6441b62a`

:::

```solidity
error LSP7VotesSignatureExpired(uint256 expiry);
```

Reverts when a signature is expired.

#### Parameters

| Name     |   Type    | Description |
| -------- | :-------: | ----------- |
| `expiry` | `uint256` | -           |

<br/>

### NoExtensionFoundForFunctionSelector

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#noextensionfoundforfunctionselector)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Error signature: `NoExtensionFoundForFunctionSelector(bytes4)`
- Error hash: `0xbb370b2b`

:::

```solidity
error NoExtensionFoundForFunctionSelector(bytes4 functionSelector);
```

reverts when there is no extension for the function selector being called with

#### Parameters

| Name               |   Type   | Description |
| ------------------ | :------: | ----------- |
| `functionSelector` | `bytes4` | -           |

<br/>

### OperatorAllowanceCannotBeIncreasedFromZero

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#operatorallowancecannotbeincreasedfromzero)
- Solidity implementation: [`LSP7VotesInitAbstract.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/extensions/LSP7Votes/LSP7VotesInitAbstract.sol)
- Error signature: `OperatorAllowanceCannotBeIncreasedFromZero(address)`
- Error hash: `0xcba6e977`

:::

```solidity
error OperatorAllowanceCannotBeIncreasedFromZero(address operator);
```

Reverts when token owner call [`increaseAllowance`](#increaseallowance) for an operator that does not have any allowance

#### Parameters

| Name       |   Type    | Description |
| ---------- | :-------: | ----------- |
| `operator` | `address` | -           |

<br/>
