<!-- This file is auto-generated. Do not edit! -->
<!-- Check `@lukso-network/lsp-smart-contracts/CONTRIBUTING.md#solidity-code-comments` for more information. -->

# LSP8CustomizableTokenInit

:::info Standard Specifications

[`LSP-8-IdentifiableDigitalAsset`](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md)

:::
:::info Solidity implementation

[`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)

:::

> LSP8CustomizableTokenInit

A customizable LSP8 token that implements multiple features and uses role-based exemptions. This version of the contract is the implementation to use behind proxies. Implements [`LSP8BurnableInitAbstract`](#lsp8burnableinitabstract) to allow burning. Implements [`LSP8MintableInitAbstract`](#lsp8mintableinitabstract) to allow minting. Implements [`LSP8CappedSupplyInitAbstract`](#lsp8cappedsupplyinitabstract) to set total supply cap. Implements [`LSP8CappedBalanceInitAbstract`](#lsp8cappedbalanceinitabstract) to set balance caps. Implements [`LSP8NonTransferableInitAbstract`](#lsp8nontransferableinitabstract) to restrict transfers. Implements [`LSP8RevokableInitAbstract`](#lsp8revokableinitabstract) to allow revoking tokens.

## Public Methods

Public methods are accessible externally from users, allowing interaction with this function from dApps or other smart contracts.
When marked as 'public', a method can be called both externally and internally, on the other hand, when marked as 'external', a method can only be called externally.

### constructor

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#constructor)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)

:::

```solidity
constructor();
```

_Deploying a LSP8IdentifiableDigitalAsset with name `name_`, symbol `symbol_`, owned by address `newOwner_` with tokenId format `lsp8TokenIdFormat_`._

Locks the base implementation contract from being initialized.

<br/>

### fallback

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#fallback)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)

:::

```solidity
fallback(bytes calldata callData) external payable returns (bytes memory);
```

<br/>

### receive

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#receive)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)

:::

```solidity
receive() external payable;
```

<br/>

### DEFAULT_ADMIN_ROLE

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#default_admin_role)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `DEFAULT_ADMIN_ROLE()`
- Function selector: `0xa217fddf`

:::

```solidity
function DEFAULT_ADMIN_ROLE() external view returns (bytes32);
```

The default admin role. Value is `bytes32(0)` per OZ convention.

#### Returns

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| `0`  | `bytes32` | -           |

<br/>

### MINTER_ROLE

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#minter_role)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `MINTER_ROLE()`
- Function selector: `0xd5391393`

:::

```solidity
function MINTER_ROLE() external view returns (bytes32);
```

keccak256("MINTER_ROLE")

#### Returns

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| `0`  | `bytes32` | -           |

<br/>

### NON_TRANSFERABLE_BYPASS_ROLE

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#non_transferable_bypass_role)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `NON_TRANSFERABLE_BYPASS_ROLE()`
- Function selector: `0x12318ac4`

:::

```solidity
function NON_TRANSFERABLE_BYPASS_ROLE() external view returns (bytes32);
```

keccak256("NON_TRANSFERABLE_BYPASS_ROLE")

#### Returns

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| `0`  | `bytes32` | -           |

<br/>

### REVOKER_ROLE

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#revoker_role)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `REVOKER_ROLE()`
- Function selector: `0x7c4acabf`

:::

```solidity
function REVOKER_ROLE() external view returns (bytes32);
```

keccak256("REVOKER_ROLE")

#### Returns

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| `0`  | `bytes32` | -           |

<br/>

### UNCAPPED_BALANCE_ROLE

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#uncapped_balance_role)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `UNCAPPED_BALANCE_ROLE()`
- Function selector: `0x94187753`

:::

```solidity
function UNCAPPED_BALANCE_ROLE() external view returns (bytes32);
```

keccak256("UNCAPPED_BALANCE_ROLE")

#### Returns

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| `0`  | `bytes32` | -           |

<br/>

### authorizeOperator

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#authorizeoperator)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `authorizeOperator(address,bytes32,bytes)`
- Function selector: `0x86a10ddd`

:::

```solidity
function authorizeOperator(
  address operator,
  bytes32 tokenId,
  bytes operatorNotificationData
) external nonpayable;
```

Allow an `operator` address to transfer or burn a specific `tokenId` on behalf of its token owner. See [`isOperatorFor`](#isoperatorfor). Notify the operator based on the LSP1-UniversalReceiver standard

<blockquote>

**Requirements:**

- `tokenId` must exist.
- caller MUST be the [`tokenOwnerOf`](#tokenownerof) `tokenId`.
- the owner of a `tokenId` cannot grant itself as an `operator` (`operator` cannot be the calling address).
- `operator` cannot be the zero address.

</blockquote>

<blockquote>

**Emitted events:**

- [`OperatorAuthorizationChanged`](#operatorauthorizationchanged) event.

</blockquote>

#### Parameters

| Name                       |   Type    | Description                                     |
| -------------------------- | :-------: | ----------------------------------------------- |
| `operator`                 | `address` | The address to authorize as an operator.        |
| `tokenId`                  | `bytes32` | The token ID operator has access to.            |
| `operatorNotificationData` |  `bytes`  | The data to notify the operator about via LSP1. |

<br/>

### balanceOf

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#balanceof)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `balanceOf(address)`
- Function selector: `0x70a08231`

:::

```solidity
function balanceOf(address tokenOwner) external view returns (uint256);
```

Get the number of token IDs owned by `tokenOwner`.

#### Parameters

| Name         |   Type    | Description             |
| ------------ | :-------: | ----------------------- |
| `tokenOwner` | `address` | The address to query \* |

#### Returns

| Name |   Type    | Description                                           |
| ---- | :-------: | ----------------------------------------------------- |
| `0`  | `uint256` | The total number of token IDs that `tokenOwner` owns. |

<br/>

### batchCalls

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#batchcalls)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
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

### burn

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#burn)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `burn(bytes32,bytes)`
- Function selector: `0x6c79b70b`

:::

```solidity
function burn(bytes32 tokenId, bytes data) external nonpayable;
```

#### Parameters

| Name      |   Type    | Description |
| --------- | :-------: | ----------- |
| `tokenId` | `bytes32` | -           |
| `data`    |  `bytes`  | -           |

<br/>

### disableMinting

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#disableminting)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `disableMinting()`
- Function selector: `0x7e5cd5c1`

:::

:::info

The list of addresses holding the `MINTER_ROLE` remains populated after the minting feature is switched off.

:::

:::caution Warning

Once this function is called, any address holding the `MINTER_ROLE` will be inoperable.

:::

```solidity
function disableMinting() external nonpayable;
```

_Disables minting of new tokens permanently._

Can only be called by the contract owner. Prevents further calls to mint after invocation.

<blockquote>

**Emitted events:**

- [`MintingDisabled`](#mintingdisabled) event.

</blockquote>

<br/>

### disableRevokable

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#disablerevokable)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `disableRevokable()`
- Function selector: `0xc282ca78`

:::

:::info

The list of addresses holding the `REVOKER_ROLE` remains populated after the revokable feature is switched off.

:::

:::caution Warning

Once this function is called, any address holding the `REVOKER_ROLE` will be inoperable.

:::

```solidity
function disableRevokable() external nonpayable;
```

_Disables token revocation permanently._

Can only be called by the contract owner. Prevents further calls to revoke after invocation.

<br/>

### getData

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#getdata)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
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

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#getdatabatch)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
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

### getDataBatchForTokenIds

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#getdatabatchfortokenids)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `getDataBatchForTokenIds(bytes32[],bytes32[])`
- Function selector: `0x1d26fce6`

:::

```solidity
function getDataBatchForTokenIds(
  bytes32[] tokenIds,
  bytes32[] dataKeys
) external view returns (bytes[] dataValues);
```

_Retrieves data in batch for multiple `tokenId` and `dataKey` pairs._

#### Parameters

| Name       |    Type     | Description                                           |
| ---------- | :---------: | ----------------------------------------------------- |
| `tokenIds` | `bytes32[]` | An array of token IDs.                                |
| `dataKeys` | `bytes32[]` | An array of data keys corresponding to the token IDs. |

#### Returns

| Name         |   Type    | Description                                                       |
| ------------ | :-------: | ----------------------------------------------------------------- |
| `dataValues` | `bytes[]` | An array of data values for each pair of `tokenId` and `dataKey`. |

<br/>

### getDataForTokenId

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#getdatafortokenid)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `getDataForTokenId(bytes32,bytes32)`
- Function selector: `0x16e023b3`

:::

```solidity
function getDataForTokenId(
  bytes32 tokenId,
  bytes32 dataKey
) external view returns (bytes dataValue);
```

_Retrieves data for a specific `tokenId` and `dataKey`._

#### Parameters

| Name      |   Type    | Description                        |
| --------- | :-------: | ---------------------------------- |
| `tokenId` | `bytes32` | The unique identifier for a token. |
| `dataKey` | `bytes32` | The key for the data to retrieve.  |

#### Returns

| Name        |  Type   | Description                                                       |
| ----------- | :-----: | ----------------------------------------------------------------- |
| `dataValue` | `bytes` | The data value associated with the given `tokenId` and `dataKey`. |

<br/>

### getOperatorsOf

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#getoperatorsof)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `getOperatorsOf(bytes32)`
- Function selector: `0x49a6078d`

:::

```solidity
function getOperatorsOf(bytes32 tokenId) external view returns (address[]);
```

Returns all `operator` addresses that are allowed to transfer or burn a specific `tokenId` on behalf of its owner.

#### Parameters

| Name      |   Type    | Description                            |
| --------- | :-------: | -------------------------------------- |
| `tokenId` | `bytes32` | The token ID to get the operators for. |

#### Returns

| Name |    Type     | Description                                                                                                  |
| ---- | :---------: | ------------------------------------------------------------------------------------------------------------ |
| `0`  | `address[]` | An array of operators allowed to transfer or burn a specific `tokenId`. Requirements - `tokenId` must exist. |

<br/>

### getRoleAdmin

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#getroleadmin)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `getRoleAdmin(bytes32)`
- Function selector: `0x248a9ca3`

:::

```solidity
function getRoleAdmin(bytes32 role) external view returns (bytes32);
```

Returns the admin role that controls `role`. See [`grantRole`](#grantrole) and [`revokeRole`](#revokerole). To change a role's admin, use [`AccessControl-_setRoleAdmin`](#accesscontrol-_setroleadmin).

#### Parameters

| Name   |   Type    | Description |
| ------ | :-------: | ----------- |
| `role` | `bytes32` | -           |

#### Returns

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| `0`  | `bytes32` | -           |

<br/>

### getRoleMember

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#getrolemember)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `getRoleMember(bytes32,uint256)`
- Function selector: `0x9010d07c`

:::

```solidity
function getRoleMember(
  bytes32 role,
  uint256 index
) external view returns (address);
```

Returns one of the accounts that have `role`. `index` must be a value between 0 and [`getRoleMemberCount`](#getrolemembercount), non-inclusive. Role bearers are not sorted in any particular way, and their ordering may change at any point. WARNING: When using [`getRoleMember`](#getrolemember) and [`getRoleMemberCount`](#getrolemembercount), make sure you perform all queries on the same block. See the [**following**](https://forum.openzeppelin.com/t/iterating-over-elements-on-enumerableset-in-openzeppelin-contracts/2296[forum) post] for more information.

#### Parameters

| Name    |   Type    | Description |
| ------- | :-------: | ----------- |
| `role`  | `bytes32` | -           |
| `index` | `uint256` | -           |

#### Returns

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| `0`  | `address` | -           |

<br/>

### getRoleMemberCount

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#getrolemembercount)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `getRoleMemberCount(bytes32)`
- Function selector: `0xca15c873`

:::

```solidity
function getRoleMemberCount(bytes32 role) external view returns (uint256);
```

Returns the number of accounts that have `role`. Can be used together with [`getRoleMember`](#getrolemember) to enumerate all bearers of a role.

#### Parameters

| Name   |   Type    | Description |
| ------ | :-------: | ----------- |
| `role` | `bytes32` | -           |

#### Returns

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| `0`  | `uint256` | -           |

<br/>

### getRoleMembers

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#getrolemembers)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `getRoleMembers(bytes32)`
- Function selector: `0xa3246ad3`

:::

:::caution Warning

This function copies the entire role membership set into memory. For roles with a large number of members, this may consume a significant amount of gas. If calling this function on-chain, consider calling `[`getRoleMember`](#getrolemember)` repeatedly, using `getRoleMemberCount` to know as max index. This function is primarily intended for off-chain usage.

:::

```solidity
function getRoleMembers(bytes32 role) external view returns (address[]);
```

_Returns all members that hold `role`._

Convenience function that returns the full membership array in a single call. Equivalent to calling [`getRoleMember`](#getrolemember) for each index from `0` to `getRoleMemberCount(role)

- 1`.

#### Parameters

| Name   |   Type    | Description                               |
| ------ | :-------: | ----------------------------------------- |
| `role` | `bytes32` | The role identifier to query members for. |

#### Returns

| Name |    Type     | Description                                                   |
| ---- | :---------: | ------------------------------------------------------------- |
| `0`  | `address[]` | An array of addresses that currently hold the specified role. |

<br/>

### grantRole

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#grantrole)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `grantRole(bytes32,address)`
- Function selector: `0x2f2ff15d`

:::

```solidity
function grantRole(bytes32 role, address account) external nonpayable;
```

Grants `role` to `account`.

<blockquote>

**Requirements:**

- The caller must hold the admin role for `role`.

</blockquote>

#### Parameters

| Name      |   Type    | Description |
| --------- | :-------: | ----------- |
| `role`    | `bytes32` | -           |
| `account` | `address` | -           |

<br/>

### hasRole

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#hasrole)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `hasRole(bytes32,address)`
- Function selector: `0x91d14854`

:::

```solidity
function hasRole(bytes32 role, address account) external view returns (bool);
```

Returns `true` if `account` has been granted `role`.

#### Parameters

| Name      |   Type    | Description |
| --------- | :-------: | ----------- |
| `role`    | `bytes32` | -           |
| `account` | `address` | -           |

#### Returns

| Name |  Type  | Description |
| ---- | :----: | ----------- |
| `0`  | `bool` | -           |

<br/>

### initialize

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#initialize)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `initialize(string,string,address,uint256,uint256,LSP8MintableParams,LSP8CappedParams,LSP8NonTransferableParams,LSP8RevokableParams)`
- Function selector: `0x48c4f93e`

:::

```solidity
function initialize(
  string name_,
  string symbol_,
  address newOwner_,
  uint256 lsp4TokenType_,
  uint256 lsp8TokenIdFormat_,
  struct LSP8MintableParams mintableParams,
  struct LSP8CappedParams cappedParams,
  struct LSP8NonTransferableParams nonTransferableParams,
  struct LSP8RevokableParams revokableParams
)
  external nonpayable;
```

_Initializes the token with name, symbol, owner, and customizable features._

Sets up minting, balance cap, transfer restrictions and supply cap. Mints initial tokens if specified. Reverts if initialMintTokenIds length exceeds tokenSupplyCap.

#### Parameters

| Name                    |                Type                | Description                                                                         |
| ----------------------- | :--------------------------------: | ----------------------------------------------------------------------------------- |
| `name_`                 |              `string`              | The name of the token.                                                              |
| `symbol_`               |              `string`              | The symbol of the token.                                                            |
| `newOwner_`             |             `address`              | The initial owner of the token.                                                     |
| `lsp4TokenType_`        |             `uint256`              | The LSP4 token type (e.g., 1 for NFT, 2 for Collection).                            |
| `lsp8TokenIdFormat_`    |             `uint256`              | The format of tokenIds (= NFTs) that this contract will create.                     |
| `mintableParams`        |    `struct LSP8MintableParams`     | Deployment configuration for minting feature (see above).                           |
| `cappedParams`          |     `struct LSP8CappedParams`      | Deployment configuration for capped balance and capped supply features (see above). |
| `nonTransferableParams` | `struct LSP8NonTransferableParams` | Deployment configuration for non-transferable feature (see above).                  |
| `revokableParams`       |    `struct LSP8RevokableParams`    | -                                                                                   |

<br/>

### isMintable

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#ismintable)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `isMintable()`
- Function selector: `0x46b45af7`

:::

```solidity
function isMintable() external view returns (bool);
```

_Indicates whether minting is currently enabled._

#### Returns

| Name |  Type  | Description |
| ---- | :----: | ----------- |
| `0`  | `bool` | -           |

<br/>

### isOperatorFor

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#isoperatorfor)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `isOperatorFor(address,bytes32)`
- Function selector: `0x2a3654a4`

:::

:::info

The tokenOwner is its own operator.

:::

```solidity
function isOperatorFor(
  address operator,
  bytes32 tokenId
) external view returns (bool);
```

Returns whether `operator` address is an operator for a given `tokenId`.

<blockquote>

**Requirements:**

- `tokenId` must exist.
- caller must be the current [`tokenOwnerOf`](#tokenownerof) `tokenId`.

</blockquote>

#### Parameters

| Name       |   Type    | Description                                                   |
| ---------- | :-------: | ------------------------------------------------------------- |
| `operator` | `address` | The address to query operator status for.                     |
| `tokenId`  | `bytes32` | The token ID to check if `operator` is allowed to operate on. |

#### Returns

| Name |  Type  | Description                                                           |
| ---- | :----: | --------------------------------------------------------------------- |
| `0`  | `bool` | `true` if `operator` is an operator for `tokenId`, `false` otherwise. |

<br/>

### isRevokable

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#isrevokable)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `isRevokable()`
- Function selector: `0x9e045773`

:::

```solidity
function isRevokable() external view returns (bool);
```

_Returns whether the feature to revoke tokens from users is enabled or not._

#### Returns

| Name |  Type  | Description |
| ---- | :----: | ----------- |
| `0`  | `bool` | -           |

<br/>

### isTransferable

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#istransferable)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `isTransferable()`
- Function selector: `0x2121dc75`

:::

```solidity
function isTransferable() external view returns (bool);
```

_Checks if the token is currently transferable._

Returns true if the token is transferable (based on the lock period). Note that transfers from addresses holding the bypass role and burning (transfers to address(0)) is always allowed, regardless of transferability status.

#### Returns

| Name |  Type  | Description                                         |
| ---- | :----: | --------------------------------------------------- |
| `0`  | `bool` | True if the token is transferable, false otherwise. |

<br/>

### makeTransferable

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#maketransferable)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `makeTransferable()`
- Function selector: `0x696fd68c`

:::

:::info

The list of addresses holding the `NON_TRANSFERABLE_BYPASS_ROLE` remains populated after the non-transferable feature is switched off.

:::

```solidity
function makeTransferable() external nonpayable;
```

_Removes all transfer lock, enabling token transfers for all addresses._

Can only be called by the contract owner. Sets both lock periods to 0.

<br/>

### mint

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#mint)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `mint(address,bytes32,bool,bytes)`
- Function selector: `0xaf255b61`

:::

```solidity
function mint(
  address to,
  bytes32 tokenId,
  bool force,
  bytes data
) external nonpayable;
```

_Mints a new token with the specified tokenId to a given address._

Mints a token with `tokenId` to `to`, callable only by the contract owner. Emits a Transfer event as defined in ILSP8IdentifiableDigitalAsset. Reverts if `to` is the zero address, if minting is disabled, or if the tokenId already exists.

#### Parameters

| Name      |   Type    | Description                                                                                              |
| --------- | :-------: | -------------------------------------------------------------------------------------------------------- |
| `to`      | `address` | The address to receive the minted token.                                                                 |
| `tokenId` | `bytes32` | The unique identifier for the token to mint.                                                             |
| `force`   |  `bool`   | When true, allows minting to any address; when false, requires `to` to support LSP1 UniversalReceiver.   |
| `data`    |  `bytes`  | Additional data included in the Transfer event and sent to `to`'s UniversalReceiver hook, if applicable. |

<br/>

### nonTransferabilityEnabled

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#nontransferabilityenabled)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `nonTransferabilityEnabled()`
- Function selector: `0x34ac6823`

:::

```solidity
function nonTransferabilityEnabled() external view returns (bool);
```

_Returns whether the transfer lock feature is still enabled._

When this returns `false`, the token has been permanently made transferable and the lock period can no longer be updated.

#### Returns

| Name |  Type  | Description |
| ---- | :----: | ----------- |
| `0`  | `bool` | -           |

<br/>

### owner

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#owner)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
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

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#renounceownership)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `renounceOwnership()`
- Function selector: `0x715018a6`

:::

```solidity
function renounceOwnership() external nonpayable;
```

Leaves the contract without owner. It will not be possible to call `onlyOwner` functions. Can only be called by the current owner. NOTE: Renouncing ownership will leave the contract without an owner, thereby disabling any functionality that is only available to the owner.

<br/>

### renounceRole

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#renouncerole)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `renounceRole(bytes32,address)`
- Function selector: `0x36568abe`

:::

:::caution Warning

The current owner cannot renounce `DEFAULT_ADMIN_ROLE` to prevent locking the contract out of role administration.

:::

```solidity
function renounceRole(
  bytes32 role,
  address callerConfirmation
) external nonpayable;
```

Allows `msg.sender` to renounce their own `role`. The `callerConfirmation` parameter must equal `msg.sender` to prevent accidental renouncement (OZ pattern). Renouncing triggers data cleanup.

<blockquote>

**Emitted events:**

- Emits [`RoleRevoked`](#rolerevoked) if `msg.sender` currently holds `role` and successfully revokes it for itself.

</blockquote>

#### Parameters

| Name                 |   Type    | Description |
| -------------------- | :-------: | ----------- |
| `role`               | `bytes32` | -           |
| `callerConfirmation` | `address` | -           |

<br/>

### revoke

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#revoke)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `revoke(address,address,bytes32,bytes)`
- Function selector: `0x84bfc8eb`

:::

```solidity
function revoke(
  address from,
  address to,
  bytes32 tokenId,
  bytes data
) external nonpayable;
```

_Revokes `tokenId` from a holder and transfers it to `to`._

Can only be called by an address holding `REVOKER_ROLE`. The destination must be either the contract owner or an address holding `REVOKER_ROLE`. The original token holder will be notified via LSP1 universalReceiver.

#### Parameters

| Name      |   Type    | Description                                              |
| --------- | :-------: | -------------------------------------------------------- |
| `from`    | `address` | The address to revoke the token from.                    |
| `to`      | `address` | The address receiving the revoked token.                 |
| `tokenId` | `bytes32` | The tokenId to revoke.                                   |
| `data`    |  `bytes`  | Additional data to include in the transfer notification. |

<br/>

### revokeOperator

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#revokeoperator)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `revokeOperator(address,bytes32,bool,bytes)`
- Function selector: `0xdb8c9663`

:::

```solidity
function revokeOperator(
  address operator,
  bytes32 tokenId,
  bool notify,
  bytes operatorNotificationData
) external nonpayable;
```

Remove access of `operator` for a given `tokenId`, disallowing it to transfer `tokenId` on behalf of its owner. See also [`isOperatorFor`](#isoperatorfor).

<blockquote>

**Requirements:**

- `tokenId` must exist.
- caller must be the [`tokenOwnerOf`](#tokenownerof) `tokenId`.
- the owner of a `tokenId` cannot grant revoke itself as an `operator` (`operator` cannot be the calling address).
- `operator` cannot be the zero address.

</blockquote>

<blockquote>

**Emitted events:**

- [`OperatorRevoked`](#operatorrevoked) event with address of the operator being revoked for the caller (token owner)..

</blockquote>

#### Parameters

| Name                       |   Type    | Description                                              |
| -------------------------- | :-------: | -------------------------------------------------------- |
| `operator`                 | `address` | The address to revoke as an operator.                    |
| `tokenId`                  | `bytes32` | The tokenId `operator` is revoked from operating on.     |
| `notify`                   |  `bool`   | Boolean indicating whether to notify the operator or not |
| `operatorNotificationData` |  `bytes`  | The data to notify the operator about via LSP1.          |

<br/>

### revokeRole

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#revokerole)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `revokeRole(bytes32,address)`
- Function selector: `0xd547741f`

:::

:::caution Warning

`DEFAULT_ADMIN_ROLE` cannot be removed from the current owner to prevent lockout.

:::

```solidity
function revokeRole(bytes32 role, address account) external nonpayable;
```

Revokes `role` from `account`. The caller must hold the admin role for `role`.

#### Parameters

| Name      |   Type    | Description |
| --------- | :-------: | ----------- |
| `role`    | `bytes32` | -           |
| `account` | `address` | -           |

<br/>

### rolesOf

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#rolesof)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `rolesOf(address)`
- Function selector: `0x2de94807`

:::

```solidity
function rolesOf(address account) external view returns (bytes32[]);
```

_Returns all roles assigned to `account`._

Uses a reverse lookup to enumerate all roles held by a given address.

#### Parameters

| Name      |   Type    | Description                     |
| --------- | :-------: | ------------------------------- |
| `account` | `address` | The address to query roles for. |

#### Returns

| Name |    Type     | Description                                           |
| ---- | :---------: | ----------------------------------------------------- |
| `0`  | `bytes32[]` | An array of role identifiers assigned to the account. |

<br/>

### setData

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#setdata)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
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

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#setdatabatch)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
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

### setDataBatchForTokenIds

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#setdatabatchfortokenids)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `setDataBatchForTokenIds(bytes32[],bytes32[],bytes[])`
- Function selector: `0xbe9f0e6f`

:::

```solidity
function setDataBatchForTokenIds(
  bytes32[] tokenIds,
  bytes32[] dataKeys,
  bytes[] dataValues
) external nonpayable;
```

_Sets data in batch for multiple `tokenId` and `dataKey` pairs._

<blockquote>

**Emitted events:**

- [`TokenIdDataChanged`](#tokeniddatachanged) event for each pair.

</blockquote>

#### Parameters

| Name         |    Type     | Description                                           |
| ------------ | :---------: | ----------------------------------------------------- |
| `tokenIds`   | `bytes32[]` | An array of token IDs.                                |
| `dataKeys`   | `bytes32[]` | An array of data keys corresponding to the token IDs. |
| `dataValues` |  `bytes[]`  | An array of values to set for the given data keys.    |

<br/>

### setDataForTokenId

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#setdatafortokenid)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `setDataForTokenId(bytes32,bytes32,bytes)`
- Function selector: `0xd6c1407c`

:::

```solidity
function setDataForTokenId(
  bytes32 tokenId,
  bytes32 dataKey,
  bytes dataValue
) external nonpayable;
```

_Sets data for a specific `tokenId` and `dataKey`._

<blockquote>

**Emitted events:**

- [`TokenIdDataChanged`](#tokeniddatachanged) event.

</blockquote>

#### Parameters

| Name        |   Type    | Description                              |
| ----------- | :-------: | ---------------------------------------- |
| `tokenId`   | `bytes32` | The unique identifier for a token.       |
| `dataKey`   | `bytes32` | The key for the data to set.             |
| `dataValue` |  `bytes`  | The value to set for the given data key. |

<br/>

### setRoleAdmin

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#setroleadmin)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `setRoleAdmin(bytes32,bytes32)`
- Function selector: `0x1e4e0091`

:::

:::caution Warning

- DO NOT expose this function without `onlyOwner` or `onlyRole(DEFAULT_ADMIN_ROLE)` access control.
- Be aware that calling `setRoleAdmin(X, X)` creates a self-admin where nobody can grant role `X` unless someone already holds role `X`.

:::

```solidity
function setRoleAdmin(bytes32 role, bytes32 adminRole) external nonpayable;
```

_Sets a new admin role for `role`._

Sets `adminRole` as the admin of `role`. Available for extensions to configure custom admin hierarchies.

<blockquote>

**Requirements:**

- `role` cannot be the `DEFAULT_ADMIN_ROLE`.
- The caller must hold the `DEFAULT_ADMIN_ROLE`.

</blockquote>

<blockquote>

**Emitted events:**

- [`RoleAdminChanged`](#roleadminchanged) with the previous and new admin roles.

</blockquote>

#### Parameters

| Name        |   Type    | Description                                        |
| ----------- | :-------: | -------------------------------------------------- |
| `role`      | `bytes32` | The role identifier being configured.              |
| `adminRole` | `bytes32` | The role that will become the new admin of `role`. |

<br/>

### supportsInterface

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#supportsinterface)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `supportsInterface(bytes4)`
- Function selector: `0x01ffc9a7`

:::

```solidity
function supportsInterface(bytes4 interfaceId) external view returns (bool);
```

Required override to resolve multiple inheritance. Calls every parent [`supportsInterface`](#supportsinterface) functions via `super` to aggregate the interface IDs supported across all inherited modules.

#### Parameters

| Name          |   Type   | Description |
| ------------- | :------: | ----------- |
| `interfaceId` | `bytes4` | -           |

#### Returns

| Name |  Type  | Description |
| ---- | :----: | ----------- |
| `0`  | `bool` | -           |

<br/>

### tokenBalanceCap

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#tokenbalancecap)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `tokenBalanceCap()`
- Function selector: `0xd1ca0188`

:::

```solidity
function tokenBalanceCap() external view returns (uint256);
```

_Retrieves the maximum number of NFTs allowed per address._

Returns the immutable balance cap set during contract deployment.

#### Returns

| Name |   Type    | Description                                                |
| ---- | :-------: | ---------------------------------------------------------- |
| `0`  | `uint256` | The maximum number of NFTs allowed for any single address. |

<br/>

### tokenIdsOf

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#tokenidsof)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `tokenIdsOf(address)`
- Function selector: `0xa3b261f2`

:::

```solidity
function tokenIdsOf(address tokenOwner) external view returns (bytes32[]);
```

Returns the list of token IDs that the `tokenOwner` address owns.

#### Parameters

| Name         |   Type    | Description                                                |
| ------------ | :-------: | ---------------------------------------------------------- |
| `tokenOwner` | `address` | The address that we want to get the list of token IDs for. |

#### Returns

| Name |    Type     | Description                                             |
| ---- | :---------: | ------------------------------------------------------- |
| `0`  | `bytes32[]` | An array of `bytes32[] tokenIds` owned by `tokenOwner`. |

<br/>

### tokenOwnerOf

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#tokenownerof)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `tokenOwnerOf(bytes32)`
- Function selector: `0x217b2270`

:::

:::info

if the `tokenId` is not owned by any address, the returned address will be `address(0)`

:::

```solidity
function tokenOwnerOf(bytes32 tokenId) external view returns (address);
```

Returns the address that owns a given `tokenId`.

<blockquote>

**Requirements:**

- `tokenId` must exist.

</blockquote>

#### Parameters

| Name      |   Type    | Description                          |
| --------- | :-------: | ------------------------------------ |
| `tokenId` | `bytes32` | The token ID to query the owner for. |

#### Returns

| Name |   Type    | Description                               |
| ---- | :-------: | ----------------------------------------- |
| `0`  | `address` | The owner address of the given `tokenId`. |

<br/>

### tokenSupplyCap

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#tokensupplycap)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `tokenSupplyCap()`
- Function selector: `0x52058d8a`

:::

```solidity
function tokenSupplyCap() external view returns (uint256);
```

_Returns the token supply cap._

If minting is enabled, returns the configured supply cap defining the maximum number of NFTs that can be minted. If minting is disabled, returns the current total supply as the effective cap (no more NFTs can be created).

#### Returns

| Name |   Type    | Description                                                  |
| ---- | :-------: | ------------------------------------------------------------ |
| `0`  | `uint256` | The maximum number of tokens that can exist in the contract. |

<br/>

### totalSupply

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#totalsupply)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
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

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#transfer)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `transfer(address,address,bytes32,bool,bytes)`
- Function selector: `0x511b6952`

:::

:::info

if the `to` address is a contract that implements LSP1, it will always be notified via its `universalReceiver(...)` function, regardless if `force` is set to `true` or `false`.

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
  bytes32 tokenId,
  bool force,
  bytes data
) external nonpayable;
```

Transfer a given `tokenId` token from the `from` address to the `to` address. If operators are set for a specific `tokenId`, all the operators are revoked after the tokenId have been transferred. The `force` parameter MUST be set to `true` when transferring tokens to Externally Owned Accounts (EOAs) or contracts that do not implement the LSP1 standard.

<blockquote>

**Requirements:**

- `from` cannot be the zero address.
- `to` cannot be the zero address.
- `from` and `to` cannot be the same address (`from` cannot send the `tokenId` to itself).
- `from` must own the given `tokenId`.
- If the caller is not `from`, it must be an operator for the `tokenId`.

</blockquote>

<blockquote>

**Emitted events:**

- [`Transfer`](#transfer) event when the `tokenId` is successfully transferred.

</blockquote>

#### Parameters

| Name      |   Type    | Description                                                                                                                                                          |
| --------- | :-------: | -------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `from`    | `address` | The address that owns the given `tokenId`.                                                                                                                           |
| `to`      | `address` | The address that will receive the `tokenId`.                                                                                                                         |
| `tokenId` | `bytes32` | The token ID to transfer.                                                                                                                                            |
| `force`   |  `bool`   | When set to `true`, the `to` address CAN be any address. When set to `false`, the `to` address MUST be a contract that supports the LSP1 UniversalReceiver standard. |
| `data`    |  `bytes`  | Any additional data the caller wants included in the emitted event, and sent in the hooks of the `from` and `to` addresses.                                          |

<br/>

### transferBatch

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#transferbatch)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `transferBatch(address[],address[],bytes32[],bool[],bytes[])`
- Function selector: `0x7e87632c`

:::

```solidity
function transferBatch(
  address[] from,
  address[] to,
  bytes32[] tokenId,
  bool[] force,
  bytes[] data
) external nonpayable;
```

Transfers multiple tokens at once based on the arrays of `from`, `to` and `tokenId`. If any transfer fails, the whole call will revert.

<blockquote>

**Requirements:**

- The arrays of `from`, `to` and `tokenId` must have the same length.
- no values in the `from` array can be the zero address.
- no values in the `to` array can be the zero address.
- `from` and `to` cannot be the same address at the same index on each arrays.
- each `tokenId` must be owned by `from`.
- If the caller is not `from`, it must be an operator of each `tokenId`.

</blockquote>

<blockquote>

**Emitted events:**

- [`Transfer`](#transfer) events on each successful token transfer.

</blockquote>

#### Parameters

| Name      |    Type     | Description                                                                                                                               |
| --------- | :---------: | ----------------------------------------------------------------------------------------------------------------------------------------- |
| `from`    | `address[]` | An array of sending addresses.                                                                                                            |
| `to`      | `address[]` | An array of recipient addresses.                                                                                                          |
| `tokenId` | `bytes32[]` | An array of token IDs to transfer.                                                                                                        |
| `force`   |  `bool[]`   | When set to `true`, `to` may be any address. When set to `false`, `to` must be a contract that supports the LSP1 standard and not revert. |
| `data`    |  `bytes[]`  | Any additional data the caller wants included in the emitted event, and sent in the hooks to the `from` and `to` addresses.               |

<br/>

### transferLockEnd

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#transferlockend)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `transferLockEnd()`
- Function selector: `0x8fb05730`

:::

```solidity
function transferLockEnd() external view returns (uint256);
```

_The end timestamp of the transfer lock period, at which point the token becomes transferable again._

#### Returns

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| `0`  | `uint256` | -           |

<br/>

### transferLockStart

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#transferlockstart)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `transferLockStart()`
- Function selector: `0xe6fc6098`

:::

```solidity
function transferLockStart() external view returns (uint256);
```

_The start timestamp of the transfer lock period, at which point the token becomes non-transferable._

#### Returns

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| `0`  | `uint256` | -           |

<br/>

### transferOwnership

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#transferownership)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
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

### updateTransferLockPeriod

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#updatetransferlockperiod)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Function signature: `updateTransferLockPeriod(uint256,uint256)`
- Function selector: `0x45e14c46`

:::

```solidity
function updateTransferLockPeriod(
  uint256 newTransferLockStart,
  uint256 newTransferLockEnd
) external nonpayable;
```

\*Updates the transfer lock period with new start and end timestamps.

- When `transferLockStart` is 0 and `transferLockEnd` is set to a non-zero value, it means no start time is set. The token is non-transferable immediately until `transferLockEnd`.

- When `transferLockStart` is set to a value and `transferLockEnd` is 0, it means the tokens becomes non-transferable at a certain point in time and indefinitely (no end time).

- To make the token always non-transferable, set `transferLockStart` to 0 and `transferLockEnd` to type(uint256).max.

- To remove the active lock while keeping the non-transferability feature configurable, set both `newTransferLockStart` and `newTransferLockEnd` to

0. In this state, transfers are currently unrestricted, but the owner can still configure a new lock period later.

- To permanently disable the non-transferability feature and prevent future lock-period updates, use the [`makeTransferable`](#maketransferable) function.\*

Can only be called by the contract owner. Reverts once [`makeTransferable`](#maketransferable) has been called.

#### Parameters

| Name                   |   Type    | Description                                           |
| ---------------------- | :-------: | ----------------------------------------------------- |
| `newTransferLockStart` | `uint256` | The new start timestamp for the transfer lock period. |
| `newTransferLockEnd`   | `uint256` | The new end timestamp for the transfer lock period.   |

<br/>

## Internal Methods

Any method labeled as `internal` serves as utility function within the contract. They can be used when writing solidity contracts that inherit from this contract. These methods can be extended or modified by overriding their internal behavior to suit specific needs.

Internal functions cannot be called externally, whether from other smart contracts, dApp interfaces, or backend services. Their restricted accessibility ensures that they remain exclusively available within the context of the current contract, promoting controlled and encapsulated usage of these internal utilities.

### \_\_LSP8CustomizableToken_init

```solidity
function __LSP8CustomizableToken_init(
  string name_,
  string symbol_,
  address newOwner_,
  uint256 lsp4TokenType_,
  uint256 lsp8TokenIdFormat_,
  struct LSP8MintableParams mintableParams,
  struct LSP8CappedParams cappedParams,
  struct LSP8NonTransferableParams nonTransferableParams,
  struct LSP8RevokableParams revokableParams
) internal nonpayable;
```

Internal initialization function.

#### Parameters

| Name                    |                Type                | Description |
| ----------------------- | :--------------------------------: | ----------- |
| `name_`                 |              `string`              | -           |
| `symbol_`               |              `string`              | -           |
| `newOwner_`             |             `address`              | -           |
| `lsp4TokenType_`        |             `uint256`              | -           |
| `lsp8TokenIdFormat_`    |             `uint256`              | -           |
| `mintableParams`        |    `struct LSP8MintableParams`     | -           |
| `cappedParams`          |     `struct LSP8CappedParams`      | -           |
| `nonTransferableParams` | `struct LSP8NonTransferableParams` | -           |
| `revokableParams`       |    `struct LSP8RevokableParams`    | -           |

<br/>

### \_nonTransferableCheck

```solidity
function _nonTransferableCheck(
  address from,
  address to,
  bytes32 tokenId,
  bool force,
  bytes data
) internal nonpayable;
```

Override to bypass the non transferable check when revokers revoke users' tokens.

#### Parameters

| Name      |   Type    | Description |
| --------- | :-------: | ----------- |
| `from`    | `address` | -           |
| `to`      | `address` | -           |
| `tokenId` | `bytes32` | -           |
| `force`   |  `bool`   | -           |
| `data`    |  `bytes`  | -           |

<br/>

### \_tokenBalanceCapCheck

```solidity
function _tokenBalanceCapCheck(
  address from,
  address to,
  bytes32 tokenId,
  bool force,
  bytes data
) internal nonpayable;
```

Override to bypass the token balance cap check when revokers revoke users' tokens.

#### Parameters

| Name      |   Type    | Description |
| --------- | :-------: | ----------- |
| `from`    | `address` | -           |
| `to`      | `address` | -           |
| `tokenId` | `bytes32` | -           |
| `force`   |  `bool`   | -           |
| `data`    |  `bytes`  | -           |

<br/>

### \_mint

```solidity
function _mint(
  address to,
  bytes32 tokenId,
  bool force,
  bytes data
) internal nonpayable;
```

Overridden function to allow minting only if:

- the minting feature is enabled, from [`LSP8MintableInitAbstract`](#lsp8mintableinitabstract)

- the total number of NFTs does not exceed the capped supply after minting, from [`LSP8CappedSupplyInitAbstract`](#lsp8cappedsupplyinitabstract)

#### Parameters

| Name      |   Type    | Description |
| --------- | :-------: | ----------- |
| `to`      | `address` | -           |
| `tokenId` | `bytes32` | -           |
| `force`   |  `bool`   | -           |
| `data`    |  `bytes`  | -           |

<br/>

### \_beforeTokenTransfer

```solidity
function _beforeTokenTransfer(
  address from,
  address to,
  bytes32 tokenId,
  bool force,
  bytes data
) internal nonpayable;
```

_Hook called before a token transfer to enforce restrictions._

Combines checks from [`LSP8CappedBalanceInitAbstract`](#lsp8cappedbalanceinitabstract) and [`LSP8NonTransferableInitAbstract`](#lsp8nontransferableinitabstract).

- Bypasses [`LSP8NonTransferableInitAbstract`](#lsp8nontransferableinitabstract) checks for senders (`from`) holding the `NON_TRANSFERABLE_BYPASS_ROLE` role.

- Bypasses [`LSP8CappedBalanceInitAbstract`](#lsp8cappedbalanceinitabstract) checks for recipients (`to`) holding the `UNCAPPED_BALANCE_ROLE` role.

- Allows minting (from address(0)) and burning to address(0) regardless of restrictions.

#### Parameters

| Name      |   Type    | Description                                           |
| --------- | :-------: | ----------------------------------------------------- |
| `from`    | `address` | The address sending the token.                        |
| `to`      | `address` | The address receiving the token.                      |
| `tokenId` | `bytes32` | The unique identifier of the token being transferred. |
| `force`   |  `bool`   | Whether to force the transfer.                        |
| `data`    |  `bytes`  | Additional data for the transfer.                     |

<br/>

### \_transferOwnership

```solidity
function _transferOwnership(address newOwner) internal nonpayable;
```

Required override to resolve multiple inheritance. Calls every parent [`_transferOwnership`](#_transferownership) function via `super` so that each inherited module updates its ownership-dependent state. When contract ownership changes, this will:

- clear the admin role for: `MINTER_ROLE`, `REVOKER_ROLE`, `NON_TRANSFERABLE_BYPASS_ROLE`, `UNCAPPED_BALANCE_ROLE`

- clear the list of addresses holding the `REVOKER_ROLE`

#### Parameters

| Name       |   Type    | Description |
| ---------- | :-------: | ----------- |
| `newOwner` | `address` | -           |

<br/>

### \_\_LSP8Revokable_init

```solidity
function __LSP8Revokable_init(
  string name_,
  string symbol_,
  address newOwner_,
  uint256 lsp4TokenType_,
  uint256 lsp8TokenIdFormat_,
  bool isRevokable_
) internal nonpayable;
```

_Initializes the LSP8Revokable contract with base token params._

Initializes the LSP8IdentifiableDigitalAsset base contract.

#### Parameters

| Name                 |   Type    | Description                                                     |
| -------------------- | :-------: | --------------------------------------------------------------- |
| `name_`              | `string`  | The name of the token.                                          |
| `symbol_`            | `string`  | The symbol of the token.                                        |
| `newOwner_`          | `address` | The owner of the contract (implicitly a revoker).               |
| `lsp4TokenType_`     | `uint256` | The token type (see LSP4).                                      |
| `lsp8TokenIdFormat_` | `uint256` | The format of tokenIds (= NFTs) that this contract will create. |
| `isRevokable_`       |  `bool`   | Whether token revocation is enabled.                            |

<br/>

### \_\_LSP8Revokable_init_unchained

```solidity
function __LSP8Revokable_init_unchained(bool isRevokable_) internal nonpayable;
```

_Unchained initializer for LSP8Revokable._

#### Parameters

| Name           |  Type  | Description |
| -------------- | :----: | ----------- |
| `isRevokable_` | `bool` | -           |

<br/>

### \_\_LSP8NonTransferable_init

```solidity
function __LSP8NonTransferable_init(
  string name_,
  string symbol_,
  address newOwner_,
  uint256 lsp4TokenType_,
  uint256 lsp8TokenIdFormat_,
  uint256 transferLockStart_,
  uint256 transferLockEnd_
) internal nonpayable;
```

_Initializes the LSP8NonTransferable contract with base token params and transfer settings._

Initializes the LSP8IdentifiableDigitalAsset base, the access control layer and transfer settings.

#### Parameters

| Name                 |   Type    | Description                                                     |
| -------------------- | :-------: | --------------------------------------------------------------- |
| `name_`              | `string`  | The name of the token.                                          |
| `symbol_`            | `string`  | The symbol of the token.                                        |
| `newOwner_`          | `address` | The owner of the contract.                                      |
| `lsp4TokenType_`     | `uint256` | The token type (see LSP4).                                      |
| `lsp8TokenIdFormat_` | `uint256` | The format of tokenIds (= NFTs) that this contract will create. |
| `transferLockStart_` | `uint256` | The start timestamp of the transfer lock period, 0 to disable.  |
| `transferLockEnd_`   | `uint256` | The end timestamp of the transfer lock period, 0 to disable.    |

<br/>

### \_\_LSP8NonTransferable_init_unchained

```solidity
function __LSP8NonTransferable_init_unchained(
  uint256 transferLockStart_,
  uint256 transferLockEnd_
) internal nonpayable;
```

_Unchained initializer for the transfer settings._

Sets lock period.

#### Parameters

| Name                 |   Type    | Description                                                    |
| -------------------- | :-------: | -------------------------------------------------------------- |
| `transferLockStart_` | `uint256` | The start timestamp of the transfer lock period, 0 to disable. |
| `transferLockEnd_`   | `uint256` | The end timestamp of the transfer lock period, 0 to disable.   |

<br/>

### \_\_LSP8CappedSupply_init

```solidity
function __LSP8CappedSupply_init(
  string name_,
  string symbol_,
  address newOwner_,
  uint256 lsp4TokenType_,
  uint256 lsp8TokenIdFormat_,
  uint256 tokenSupplyCap_
) internal nonpayable;
```

_Initializes the LSP8CappedSupply contract with base token params and supply cap._

Initializes the LSP8IdentifiableDigitalAsset base and sets the maximum token supply cap.

#### Parameters

| Name                 |   Type    | Description                                                     |
| -------------------- | :-------: | --------------------------------------------------------------- |
| `name_`              | `string`  | The name of the token.                                          |
| `symbol_`            | `string`  | The symbol of the token.                                        |
| `newOwner_`          | `address` | The owner of the contract.                                      |
| `lsp4TokenType_`     | `uint256` | The token type (see LSP4).                                      |
| `lsp8TokenIdFormat_` | `uint256` | The format of tokenIds (= NFTs) that this contract will create. |
| `tokenSupplyCap_`    | `uint256` | The maximum total supply, 0 to disable.                         |

<br/>

### \_\_LSP8CappedSupply_init_unchained

```solidity
function __LSP8CappedSupply_init_unchained(
  uint256 tokenSupplyCap_
) internal nonpayable;
```

_Unchained initializer for the token supply cap._

Sets the maximum token supply cap.

#### Parameters

| Name              |   Type    | Description                             |
| ----------------- | :-------: | --------------------------------------- |
| `tokenSupplyCap_` | `uint256` | The maximum total supply, 0 to disable. |

<br/>

### \_tokenSupplyCapCheck

```solidity
function _tokenSupplyCapCheck(
  address,
  bytes32,
  bool,
  bytes
) internal nonpayable;
```

Checks if minting a new token would exceed the token supply cap.

#### Parameters

| Name |   Type    | Description |
| ---- | :-------: | ----------- |
| ``   | `address` | -           |
| ``   | `bytes32` | -           |
| ``   |  `bool`   | -           |
| ``   |  `bytes`  | -           |

<br/>

### \_\_LSP8CappedBalance_init

```solidity
function __LSP8CappedBalance_init(
  string name_,
  string symbol_,
  address newOwner_,
  uint256 lsp4TokenType_,
  uint256 lsp8TokenIdFormat_,
  uint256 tokenBalanceCap_
) internal nonpayable;
```

_Initializes the LSP8CappedBalance contract with base token params and balance cap._

Initializes the LSP8IdentifiableDigitalAsset base, the access control layer and the balance cap.

#### Parameters

| Name                 |   Type    | Description                                                     |
| -------------------- | :-------: | --------------------------------------------------------------- |
| `name_`              | `string`  | The name of the token.                                          |
| `symbol_`            | `string`  | The symbol of the token.                                        |
| `newOwner_`          | `address` | The owner of the contract.                                      |
| `lsp4TokenType_`     | `uint256` | The token type (see LSP4).                                      |
| `lsp8TokenIdFormat_` | `uint256` | The format of tokenIds (= NFTs) that this contract will create. |
| `tokenBalanceCap_`   | `uint256` | The maximum number of NFTs per address, 0 to disable.           |

<br/>

### \_\_LSP8CappedBalance_init_unchained

```solidity
function __LSP8CappedBalance_init_unchained(
  uint256 tokenBalanceCap_
) internal nonpayable;
```

_Unchained initializer for the balance cap._

Sets the balance cap. If set, grants the initial uncapped balance role exemption to the contract owner.

#### Parameters

| Name               |   Type    | Description                                                          |
| ------------------ | :-------: | -------------------------------------------------------------------- |
| `tokenBalanceCap_` | `uint256` | The maximum number of NFTs allowed per address. Set to 0 to disable. |

<br/>

### \_\_LSP8Mintable_init

:::info

If `mintable_` is set to `true` then it can be disabled using `disableMinting()` function later on.

:::

```solidity
function __LSP8Mintable_init(
  string name_,
  string symbol_,
  address newOwner_,
  uint256 lsp4TokenType_,
  uint256 lsp8TokenIdFormat_,
  bool mintable_
) internal nonpayable;
```

_Initializes the LSP8Mintable contract with base token params and minting status._

Initializes the LSP8IdentifiableDigitalAsset base and sets the initial minting status.

#### Parameters

| Name                 |   Type    | Description                                                           |
| -------------------- | :-------: | --------------------------------------------------------------------- |
| `name_`              | `string`  | The name of the token.                                                |
| `symbol_`            | `string`  | The symbol of the token.                                              |
| `newOwner_`          | `address` | The owner of the contract.                                            |
| `lsp4TokenType_`     | `uint256` | The token type (see LSP4).                                            |
| `lsp8TokenIdFormat_` | `uint256` | The format of tokenIds (= NFTs) that this contract will create.       |
| `mintable_`          |  `bool`   | True to enable minting after deployment, false to disable it forever. |

<br/>

### \_\_LSP8Mintable_init_unchained

```solidity
function __LSP8Mintable_init_unchained(bool mintable_) internal nonpayable;
```

_Unchained initializer for the minting status._

Sets the initial minting status.

#### Parameters

| Name        |  Type  | Description                                                           |
| ----------- | :----: | --------------------------------------------------------------------- |
| `mintable_` | `bool` | True to enable minting after deployment, false to disable it forever. |

<br/>

### \_\_AccessControlExtended_init

```solidity
function __AccessControlExtended_init() internal nonpayable;
```

Chained initializer that grants DEFAULT_ADMIN_ROLE to the initial owner, so they appear in enumeration (getRoleMember, rolesOf) and can administer roles from initialization.

<br/>

### \_\_AccessControlExtended_init_unchained

```solidity
function __AccessControlExtended_init_unchained() internal nonpayable;
```

Standalone initializer. Only grants DEFAULT_ADMIN_ROLE to the contract owner. Use when the LSP8 base is already initialized through another path.

<br/>

### \_grantRole

```solidity
function _grantRole(bytes32 role, address account) internal nonpayable;
```

Grants `role` to `account`. No-op if the account already holds the role (matching OZ behavior). Updates both forward and reverse lookups.

<blockquote>

**Emitted events:**

- [`RoleGranted`](#rolegranted) if the role was newly granted.

</blockquote>

#### Parameters

| Name      |   Type    | Description |
| --------- | :-------: | ----------- |
| `role`    | `bytes32` | -           |
| `account` | `address` | -           |

<br/>

### \_revokeRole

```solidity
function _revokeRole(bytes32 role, address account) internal nonpayable;
```

Revokes `role` from `account`. No-op if the account does not hold the role. Auto-clears auxiliary data if any exists.

<blockquote>

**Emitted events:**

- Emits [`RoleRevoked`](#rolerevoked) if the role was revoked.

</blockquote>

#### Parameters

| Name      |   Type    | Description |
| --------- | :-------: | ----------- |
| `role`    | `bytes32` | -           |
| `account` | `address` | -           |

<br/>

### \_checkRole

:::caution Warning

Overriding this function changes the behavior of the [`onlyRole`](#onlyrole) modifier.

:::

```solidity
function _checkRole(bytes32 role) internal view;
```

Checks that `msg.sender` has `role`. Reverts with [`AccessControlUnauthorizedAccount`](#accesscontrolunauthorizedaccount) if the check fails.

#### Parameters

| Name   |   Type    | Description |
| ------ | :-------: | ----------- |
| `role` | `bytes32` | -           |

<br/>

### \_checkRole

```solidity
function _checkRole(bytes32 role, address account) internal view;
```

Checks that `account` has `role`. Reverts with [`AccessControlUnauthorizedAccount`](#accesscontrolunauthorizedaccount) if the account does not explicitly hold the role.

#### Parameters

| Name      |   Type    | Description |
| --------- | :-------: | ----------- |
| `role`    | `bytes32` | -           |
| `account` | `address` | -           |

<br/>

### \_hasRole

```solidity
function _hasRole(bytes32 role, address account) internal view returns (bool);
```

#### Parameters

| Name      |   Type    | Description |
| --------- | :-------: | ----------- |
| `role`    | `bytes32` | -           |
| `account` | `address` | -           |

#### Returns

| Name |  Type  | Description |
| ---- | :----: | ----------- |
| `0`  | `bool` | -           |

<br/>

### \_setRoleAdmin

```solidity
function _setRoleAdmin(bytes32 role, bytes32 adminRole) internal nonpayable;
```

#### Parameters

| Name        |   Type    | Description |
| ----------- | :-------: | ----------- |
| `role`      | `bytes32` | -           |
| `adminRole` | `bytes32` | -           |

<br/>

### \_initialize

:::caution Warning

Make sure the tokenId format provided on deployment is correct, as it can only be set once and cannot be changed in the ERC725Y storage after the contract has been initialized.

:::

```solidity
function _initialize(
  string name_,
  string symbol_,
  address newOwner_,
  uint256 lsp4TokenType_,
  uint256 lsp8TokenIdFormat_
) internal nonpayable;
```

Initialize a `LSP8IdentifiableDigitalAsset` contract and set the tokenId format inside the ERC725Y storage of the contract. This will also set the token `name_` and `symbol_` under the ERC725Y data keys `LSP4TokenName` and `LSP4TokenSymbol`.

#### Parameters

| Name                 |   Type    | Description                                                                                          |
| -------------------- | :-------: | ---------------------------------------------------------------------------------------------------- |
| `name_`              | `string`  | The name of the token                                                                                |
| `symbol_`            | `string`  | The symbol of the token                                                                              |
| `newOwner_`          | `address` | The owner of the the token-Metadata                                                                  |
| `lsp4TokenType_`     | `uint256` | The type of token this digital asset contract represents (`0` = Token, `1` = NFT, `2` = Collection). |
| `lsp8TokenIdFormat_` | `uint256` | The format of tokenIds (= NFTs) that this contract will create.                                      |

<br/>

### \_fallbackLSP17Extendable

:::info

The LSP8 Token contract should not hold any native tokens. Any native tokens received by the contract will be forwarded to the extension address mapped to the selector from `msg.sig`.

:::

```solidity
function _fallbackLSP17Extendable(
  bytes callData
) internal nonpayable returns (bytes);
```

Forwards the call with the received value to an extension mapped to a function selector. Calls [`_getExtensionAndForwardValue`](#_getextensionandforwardvalue) to get the address of the extension mapped to the function selector being called on the account. If there is no extension, the address(0) will be returned. We will always forward the value to the extension, as the LSP8 contract is not supposed to hold any native tokens. Reverts if there is no extension for the function being called. If there is an extension for the function selector being called, it calls the extension with the CALL opcode, passing the [`msg.data`](#msg.data) appended with the 20 bytes of the [`msg.sender`](#msg.sender) and 32 bytes of the [`msg.value`](#msg.value)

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

### \_setData

```solidity
function _setData(bytes32 dataKey, bytes dataValue) internal nonpayable;
```

The ERC725Y data key `_LSP8_TOKENID_FORMAT_KEY` cannot be changed once the identifiable digital asset contract has been deployed.

#### Parameters

| Name        |   Type    | Description |
| ----------- | :-------: | ----------- |
| `dataKey`   | `bytes32` | -           |
| `dataValue` |  `bytes`  | -           |

<br/>

### \_isOperatorOrOwner

```solidity
function _isOperatorOrOwner(
  address caller,
  bytes32 tokenId
) internal view returns (bool);
```

verifies if the `caller` is operator or owner for the `tokenId`

#### Parameters

| Name      |   Type    | Description |
| --------- | :-------: | ----------- |
| `caller`  | `address` | -           |
| `tokenId` | `bytes32` | -           |

#### Returns

| Name |  Type  | Description                                  |
| ---- | :----: | -------------------------------------------- |
| `0`  | `bool` | true if `caller` is either operator or owner |

<br/>

### \_revokeOperator

```solidity
function _revokeOperator(
  address operator,
  address tokenOwner,
  bytes32 tokenId,
  bool notified,
  bytes operatorNotificationData
) internal nonpayable;
```

removes `operator` from the list of operators for the `tokenId`

#### Parameters

| Name                       |   Type    | Description |
| -------------------------- | :-------: | ----------- |
| `operator`                 | `address` | -           |
| `tokenOwner`               | `address` | -           |
| `tokenId`                  | `bytes32` | -           |
| `notified`                 |  `bool`   | -           |
| `operatorNotificationData` |  `bytes`  | -           |

<br/>

### \_clearOperators

```solidity
function _clearOperators(
  address tokenOwner,
  bytes32 tokenId
) internal nonpayable;
```

revoke all the current operators for a specific `tokenId` token which belongs to `tokenOwner`.

#### Parameters

| Name         |   Type    | Description                                       |
| ------------ | :-------: | ------------------------------------------------- |
| `tokenOwner` | `address` | The address that is the owner of the `tokenId`.   |
| `tokenId`    | `bytes32` | The token to remove the associated operators for. |

<br/>

### \_exists

```solidity
function _exists(bytes32 tokenId) internal view returns (bool);
```

Returns whether `tokenId` exists. Tokens start existing when they are minted ([`_mint`](#_mint)), and stop existing when they are burned ([`_burn`](#_burn)).

#### Parameters

| Name      |   Type    | Description |
| --------- | :-------: | ----------- |
| `tokenId` | `bytes32` | -           |

#### Returns

| Name |  Type  | Description |
| ---- | :----: | ----------- |
| `0`  | `bool` | -           |

<br/>

### \_existsOrError

```solidity
function _existsOrError(bytes32 tokenId) internal view;
```

When `tokenId` does not exist then revert with an error.

#### Parameters

| Name      |   Type    | Description |
| --------- | :-------: | ----------- |
| `tokenId` | `bytes32` | -           |

<br/>

### \_burn

:::info

Any logic in the:

- [`_beforeTokenTransfer`](#_beforetokentransfer) function will run before updating the balances and ownership of `tokenId`s.
- [`_afterTokenTransfer`](#_aftertokentransfer) function will run after updating the balances and ownership of `tokenId`s, **but before notifying the sender via LSP1**.

:::

:::tip Hint

In dApps, you can know which addresses are burning tokens by listening for the `Transfer` event and filter with the zero address as `to`.

:::

:::caution Warning

This internal function does not check if the sender is authorized or not to operate on the `tokenId`.

:::

```solidity
function _burn(bytes32 tokenId, bytes data) internal nonpayable;
```

Burn a specific `tokenId`, removing the `tokenId` from the [`tokenIdsOf`](#tokenidsof) the caller and decreasing its [`balanceOf`](#balanceof) by -1. This will also clear all the operators allowed to transfer the `tokenId`. The owner of the `tokenId` will be notified about the `tokenId` being transferred through its LSP1 [`universalReceiver`](#universalreceiver) function, if it is a contract that supports the LSP1 interface. Its [`universalReceiver`](#universalreceiver) function will receive all the parameters in the calldata packed encoded.

<blockquote>

**Requirements:**

- `tokenId` must exist.

</blockquote>

<blockquote>

**Emitted events:**

- [`Transfer`](#transfer) event with `address(0)` as the `to` address.

</blockquote>

#### Parameters

| Name      |   Type    | Description                                                                                                                 |
| --------- | :-------: | --------------------------------------------------------------------------------------------------------------------------- |
| `tokenId` | `bytes32` | The token to burn.                                                                                                          |
| `data`    |  `bytes`  | Any additional data the caller wants included in the emitted event, and sent in the LSP1 hook on the token owner's address. |

<br/>

### \_transfer

:::info

Any logic in the:

- [`_beforeTokenTransfer`](#_beforetokentransfer) function will run before updating the balances and ownership of `tokenId`s.
- [`_afterTokenTransfer`](#_aftertokentransfer) function will run after updating the balances and ownership of `tokenId`s, **but before notifying the sender/recipient via LSP1**.

:::

:::caution Warning

This internal function does not check if the sender is authorized or not to operate on the `tokenId`.

:::

```solidity
function _transfer(
  address from,
  address to,
  bytes32 tokenId,
  bool force,
  bytes data
) internal nonpayable;
```

Change the owner of the `tokenId` from `from` to `to`. Both the sender and recipient will be notified of the `tokenId` being transferred through their LSP1 [`universalReceiver`](#universalreceiver) function, if they are contracts that support the LSP1 interface. Their `universalReceiver` function will receive all the parameters in the calldata packed encoded.

<blockquote>

**Requirements:**

- `to` cannot be the zero address.
- `tokenId` token must be owned by `from`.

</blockquote>

<blockquote>

**Emitted events:**

- [`Transfer`](#transfer) event.

</blockquote>

#### Parameters

| Name      |   Type    | Description                                                                                                                |
| --------- | :-------: | -------------------------------------------------------------------------------------------------------------------------- |
| `from`    | `address` | The sender address.                                                                                                        |
| `to`      | `address` | The recipient address.                                                                                                     |
| `tokenId` | `bytes32` | The token to transfer.                                                                                                     |
| `force`   |  `bool`   | When set to `true`, `to` may be any address. When set to `false`, `to` must be a contract that supports the LSP1 standard. |
| `data`    |  `bytes`  | Additional data the caller wants included in the emitted event, and sent in the hooks to `from` and `to` addresses.        |

<br/>

### \_setDataForTokenId

```solidity
function _setDataForTokenId(
  bytes32 tokenId,
  bytes32 dataKey,
  bytes dataValue
) internal nonpayable;
```

Sets data for a specific `tokenId` and `dataKey` in the ERC725Y storage The ERC725Y data key is the hash of the `tokenId` and `dataKey` concatenated

<blockquote>

**Emitted events:**

- [`TokenIdDataChanged`](#tokeniddatachanged) event.

</blockquote>

#### Parameters

| Name        |   Type    | Description                              |
| ----------- | :-------: | ---------------------------------------- |
| `tokenId`   | `bytes32` | The unique identifier for a token.       |
| `dataKey`   | `bytes32` | The key for the data to set.             |
| `dataValue` |  `bytes`  | The value to set for the given data key. |

<br/>

### \_getDataForTokenId

```solidity
function _getDataForTokenId(
  bytes32 tokenId,
  bytes32 dataKey
) internal view returns (bytes dataValues);
```

Retrieves data for a specific `tokenId` and `dataKey` from the ERC725Y storage The ERC725Y data key is the hash of the `tokenId` and `dataKey` concatenated

#### Parameters

| Name      |   Type    | Description                        |
| --------- | :-------: | ---------------------------------- |
| `tokenId` | `bytes32` | The unique identifier for a token. |
| `dataKey` | `bytes32` | The key for the data to retrieve.  |

#### Returns

| Name         |  Type   | Description                                                       |
| ------------ | :-----: | ----------------------------------------------------------------- |
| `dataValues` | `bytes` | The data value associated with the given `tokenId` and `dataKey`. |

<br/>

### \_afterTokenTransfer

```solidity
function _afterTokenTransfer(
  address from,
  address to,
  bytes32 tokenId,
  bool force,
  bytes data
) internal nonpayable;
```

Hook that is called after any token transfer, including minting and burning. Allows to run custom logic after updating balances, but **before notifying sender/recipient via LSP1** by overriding this function.

#### Parameters

| Name      |   Type    | Description                                                                                         |
| --------- | :-------: | --------------------------------------------------------------------------------------------------- |
| `from`    | `address` | The sender address                                                                                  |
| `to`      | `address` | The recipient address                                                                               |
| `tokenId` | `bytes32` | The tokenId to transfer                                                                             |
| `force`   |  `bool`   | A boolean that describe if transfer to a `to` address that does not support LSP1 is allowed or not. |
| `data`    |  `bytes`  | The data sent alongside the transfer                                                                |

<br/>

### \_notifyTokenOperator

```solidity
function _notifyTokenOperator(
  address operator,
  bytes lsp1Data
) internal nonpayable;
```

Attempt to notify the operator `operator` about the `tokenId` being authorized. This is done by calling its [`universalReceiver`](#universalreceiver) function with the `_TYPEID_LSP8_TOKENOPERATOR` as typeId, if `operator` is a contract that supports the LSP1 interface. If `operator` is an EOA or a contract that does not support the LSP1 interface, nothing will happen and no notification will be sent.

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

Attempt to notify the token sender `from` about the `tokenId` being transferred. This is done by calling its [`universalReceiver`](#universalreceiver) function with the `_TYPEID_LSP8_TOKENSSENDER` as typeId, if `from` is a contract that supports the LSP1 interface. If `from` is an EOA or a contract that does not support the LSP1 interface, nothing will happen and no notification will be sent.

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

Attempt to notify the token receiver `to` about the `tokenId` being received. This is done by calling its [`universalReceiver`](#universalreceiver) function with the `_TYPEID_LSP8_TOKENSRECIPIENT` as typeId, if `to` is a contract that supports the LSP1 interface. If `to` is is an EOA or a contract that does not support the LSP1 interface, the behaviour will depend on the `force` boolean flag.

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

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#datachanged)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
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

### Initialized

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#initialized)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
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

### MintingStatusChanged

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#mintingstatuschanged)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Event signature: `MintingStatusChanged(bool)`
- Event topic hash: `0x41f386d449eec03c1c3b75bbba9c18df70aa19779ff47f68eab4b6a66fb399d4`

:::

```solidity
event MintingStatusChanged(bool indexed enabled);
```

Emitted when minting status is changed.

#### Parameters

| Name                    |  Type  | Description |
| ----------------------- | :----: | ----------- |
| `enabled` **`indexed`** | `bool` | -           |

<br/>

### OperatorAuthorizationChanged

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#operatorauthorizationchanged)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Event signature: `OperatorAuthorizationChanged(address,address,bytes32,bytes)`
- Event topic hash: `0x1b1b58aa2ec0cec2228b2d37124556d41f5a1f7b12f089171f896cc236671215`

:::

```solidity
event OperatorAuthorizationChanged(
  address indexed operator,
  address indexed tokenOwner,
  bytes32 indexed tokenId,
  bytes operatorNotificationData
);
```

Emitted when `tokenOwner` enables `operator` to transfer or burn the `tokenId`.

#### Parameters

| Name                       |   Type    | Description                                                          |
| -------------------------- | :-------: | -------------------------------------------------------------------- |
| `operator` **`indexed`**   | `address` | The address authorized as an operator.                               |
| `tokenOwner` **`indexed`** | `address` | The owner of the `tokenId`.                                          |
| `tokenId` **`indexed`**    | `bytes32` | The tokenId `operator` address has access on behalf of `tokenOwner`. |
| `operatorNotificationData` |  `bytes`  | The data to notify the operator about via LSP1.                      |

<br/>

### OperatorRevoked

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#operatorrevoked)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Event signature: `OperatorRevoked(address,address,bytes32,bool,bytes)`
- Event topic hash: `0xc78cd419d6136f9f1c1c6aec1d3fae098cffaf8bc86314a8f2685e32fe574e3c`

:::

```solidity
event OperatorRevoked(
  address indexed operator,
  address indexed tokenOwner,
  bytes32 indexed tokenId,
  bool notified,
  bytes operatorNotificationData
);
```

Emitted when `tokenOwner` disables `operator` to transfer or burn `tokenId` on its behalf.

#### Parameters

| Name                       |   Type    | Description                                                                        |
| -------------------------- | :-------: | ---------------------------------------------------------------------------------- |
| `operator` **`indexed`**   | `address` | The address revoked from the operator array ([`getOperatorsOf`](#getoperatorsof)). |
| `tokenOwner` **`indexed`** | `address` | The owner of the `tokenId`.                                                        |
| `tokenId` **`indexed`**    | `bytes32` | The tokenId `operator` is revoked from operating on.                               |
| `notified`                 |  `bool`   | Bool indicating whether the operator has been notified or not                      |
| `operatorNotificationData` |  `bytes`  | The data to notify the operator about via LSP1.                                    |

<br/>

### OwnershipTransferred

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#ownershiptransferred)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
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

### RevokableStatusChanged

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#revokablestatuschanged)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Event signature: `RevokableStatusChanged(bool)`
- Event topic hash: `0x67e25b3c9018f015458c04997debf5769d7c1727a0918c43acfe4daf80ac7017`

:::

```solidity
event RevokableStatusChanged(bool indexed enabled);
```

Emitted when revokable status is changed.

#### Parameters

| Name                    |  Type  | Description |
| ----------------------- | :----: | ----------- |
| `enabled` **`indexed`** | `bool` | -           |

<br/>

### RoleAdminChanged

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#roleadminchanged)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Event signature: `RoleAdminChanged(bytes32,bytes32,bytes32)`
- Event topic hash: `0xbd79b86ffe0ab8e8776151514217cd7cacd52c909f66475c3af44e129f0b00ff`

:::

```solidity
event RoleAdminChanged(
  bytes32 indexed role,
  bytes32 indexed previousAdminRole,
  bytes32 indexed newAdminRole
);
```

Emitted when `newAdminRole` is set as `role`'s admin role, replacing `previousAdminRole` `DEFAULT_ADMIN_ROLE` is the starting admin for all roles, despite [`RoleAdminChanged`](#roleadminchanged) not being emitted signaling this. _Available since v3.1._

#### Parameters

| Name                              |   Type    | Description |
| --------------------------------- | :-------: | ----------- |
| `role` **`indexed`**              | `bytes32` | -           |
| `previousAdminRole` **`indexed`** | `bytes32` | -           |
| `newAdminRole` **`indexed`**      | `bytes32` | -           |

<br/>

### RoleGranted

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#rolegranted)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Event signature: `RoleGranted(bytes32,address,address)`
- Event topic hash: `0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d`

:::

```solidity
event RoleGranted(
  bytes32 indexed role,
  address indexed account,
  address indexed sender
);
```

Emitted when `account` is granted `role`. `sender` is the account that originated the contract call, an admin role bearer except when using [`AccessControl-_setupRole`](#accesscontrol-_setuprole).

#### Parameters

| Name                    |   Type    | Description |
| ----------------------- | :-------: | ----------- |
| `role` **`indexed`**    | `bytes32` | -           |
| `account` **`indexed`** | `address` | -           |
| `sender` **`indexed`**  | `address` | -           |

<br/>

### RoleRevoked

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#rolerevoked)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Event signature: `RoleRevoked(bytes32,address,address)`
- Event topic hash: `0xf6391f5c32d9c69d2a47ea670b442974b53935d1edc7fd64eb21e047a839171b`

:::

```solidity
event RoleRevoked(
  bytes32 indexed role,
  address indexed account,
  address indexed sender
);
```

Emitted when `account` is revoked `role`. `sender` is the account that originated the contract call:

- if using `revokeRole`, it is the admin role bearer

- if using `renounceRole`, it is the role bearer (i.e. `account`)

#### Parameters

| Name                    |   Type    | Description |
| ----------------------- | :-------: | ----------- |
| `role` **`indexed`**    | `bytes32` | -           |
| `account` **`indexed`** | `address` | -           |
| `sender` **`indexed`**  | `address` | -           |

<br/>

### TokenIdDataChanged

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#tokeniddatachanged)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Event signature: `TokenIdDataChanged(bytes32,bytes32,bytes)`
- Event topic hash: `0xa6e4251f855f750545fe414f120db91c76b88def14d120969e5bb2d3f05debbb`

:::

```solidity
event TokenIdDataChanged(
  bytes32 indexed tokenId,
  bytes32 indexed dataKey,
  bytes dataValue
);
```

Emitted when setting data for `tokenId`.

#### Parameters

| Name                    |   Type    | Description                                  |
| ----------------------- | :-------: | -------------------------------------------- |
| `tokenId` **`indexed`** | `bytes32` | The tokenId which data is set for.           |
| `dataKey` **`indexed`** | `bytes32` | The data key for which a bytes value is set. |
| `dataValue`             |  `bytes`  | The value to set for the given data key.     |

<br/>

### TokenRevoked

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#tokenrevoked)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Event signature: `TokenRevoked(address,address,address,bytes32,bytes)`
- Event topic hash: `0xa0e44189cd74cca42b38714145390a2883cea7e03e260877ac743db0b43eb7df`

:::

```solidity
event TokenRevoked(
  address indexed revoker,
  address indexed from,
  address indexed to,
  bytes32 tokenId,
  bytes data
);
```

Emitted when a token is revoked from a holder.

#### Parameters

| Name                    |   Type    | Description |
| ----------------------- | :-------: | ----------- |
| `revoker` **`indexed`** | `address` | -           |
| `from` **`indexed`**    | `address` | -           |
| `to` **`indexed`**      | `address` | -           |
| `tokenId`               | `bytes32` | -           |
| `data`                  |  `bytes`  | -           |

<br/>

### Transfer

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#transfer)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Event signature: `Transfer(address,address,address,bytes32,bool,bytes)`
- Event topic hash: `0xb333c813a7426a7a11e2b190cad52c44119421594b47f6f32ace6d8c7207b2bf`

:::

```solidity
event Transfer(
  address operator,
  address indexed from,
  address indexed to,
  bytes32 indexed tokenId,
  bool force,
  bytes data
);
```

Emitted when `tokenId` token is transferred from the `from` to the `to` address.

#### Parameters

| Name                    |   Type    | Description                                                                                                                        |
| ----------------------- | :-------: | ---------------------------------------------------------------------------------------------------------------------------------- |
| `operator`              | `address` | The address of operator that sent the `tokenId`                                                                                    |
| `from` **`indexed`**    | `address` | The previous owner of the `tokenId`                                                                                                |
| `to` **`indexed`**      | `address` | The new owner of `tokenId`                                                                                                         |
| `tokenId` **`indexed`** | `bytes32` | The tokenId that was transferred                                                                                                   |
| `force`                 |  `bool`   | If the token transfer enforces the `to` recipient address to be a contract that implements the LSP1 standard or not.               |
| `data`                  |  `bytes`  | Any additional data the caller included by the caller during the transfer, and sent in the hooks to the `from` and `to` addresses. |

<br/>

### TransferLockPeriodChanged

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#transferlockperiodchanged)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Event signature: `TransferLockPeriodChanged(bool,uint256,uint256)`
- Event topic hash: `0x425e44dd36676a155d17433393a65b24c8fbb83d07ee2fa66bb951209797ff86`

:::

```solidity
event TransferLockPeriodChanged(
  bool indexed nonTransferabilityEnabled,
  uint256 indexed start,
  uint256 indexed end
);
```

Emitted when the transfer lock period is updated.

#### Parameters

| Name                                      |   Type    | Description                                                |
| ----------------------------------------- | :-------: | ---------------------------------------------------------- |
| `nonTransferabilityEnabled` **`indexed`** |  `bool`   | Whether the non-transferability feature is enabled or not. |
| `start` **`indexed`**                     | `uint256` | The new start timestamp of the transfer lock period.       |
| `end` **`indexed`**                       | `uint256` | The new end timestamp of the transfer lock period.         |

<br/>

## Errors

### AccessControlBadConfirmation

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#accesscontrolbadconfirmation)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Error signature: `AccessControlBadConfirmation()`
- Error hash: `0x6697b232`

:::

```solidity
error AccessControlBadConfirmation();
```

Reverts error when the caller of the `renounceRole` function is not the expected one. NOTE: Do not confuse with [`AccessControlUnauthorizedAccount`](#accesscontrolunauthorizedaccount).

<br/>

### AccessControlCannotSetAdminForDefaultAdminRole

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#accesscontrolcannotsetadminfordefaultadminrole)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Error signature: `AccessControlCannotSetAdminForDefaultAdminRole()`
- Error hash: `0xd0dc904b`

:::

```solidity
error AccessControlCannotSetAdminForDefaultAdminRole();
```

Reverts when trying to change the admin of the `DEFAULT_ADMIN_ROLE`. The `DEFAULT_ADMIN_ROLE` is its own admin, meaning only accounts with the `DEFAULT_ADMIN_ROLE` can grant or revoke it. This hierarchy cannot be changed.

<br/>

### AccessControlUnauthorizedAccount

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#accesscontrolunauthorizedaccount)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Error signature: `AccessControlUnauthorizedAccount(address,bytes32)`
- Error hash: `0xe2517d3f`

:::

```solidity
error AccessControlUnauthorizedAccount(address account, bytes32 neededRole);
```

Reverts when an address attempts a role-gated action and is missing the `neededRole`.

#### Parameters

| Name         |   Type    | Description                            |
| ------------ | :-------: | -------------------------------------- |
| `account`    | `address` | The address that attempted the action. |
| `neededRole` | `bytes32` | The role that was required.            |

<br/>

### ERC725Y_DataKeysValuesEmptyArray

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#erc725y_datakeysvaluesemptyarray)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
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

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#erc725y_datakeysvalueslengthmismatch)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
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

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#erc725y_msgvaluedisallowed)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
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

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#invalidextensionaddress)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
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

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#invalidfunctionselector)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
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

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#lsp4tokennamenoteditable)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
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

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#lsp4tokensymbolnoteditable)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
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

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#lsp4tokentypenoteditable)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Error signature: `LSP4TokenTypeNotEditable()`
- Error hash: `0x4ef6d7fb`

:::

```solidity
error LSP4TokenTypeNotEditable();
```

Reverts when trying to edit the data key `LSP4TokenType` after the digital asset contract has been deployed / initialized. The `LSP4TokenType` data key is located inside the ERC725Y data key-value store of the digital asset contract. It can be set only once inside the constructor / initializer when the digital asset contract is being deployed / initialized.

<br/>

### LSP8BatchCallFailed

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#lsp8batchcallfailed)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Error signature: `LSP8BatchCallFailed(uint256)`
- Error hash: `0x234eb819`

:::

```solidity
error LSP8BatchCallFailed(uint256 callIndex);
```

_Batch call failed._

Reverts when a batch call failed.

#### Parameters

| Name        |   Type    | Description |
| ----------- | :-------: | ----------- |
| `callIndex` | `uint256` | -           |

<br/>

### LSP8CannotSendToAddressZero

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#lsp8cannotsendtoaddresszero)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Error signature: `LSP8CannotSendToAddressZero()`
- Error hash: `0x24ecef4d`

:::

```solidity
error LSP8CannotSendToAddressZero();
```

Reverts when trying to send token to the zero address.

<br/>

### LSP8CannotUpdateTransferLockPeriod

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#lsp8cannotupdatetransferlockperiod)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Error signature: `LSP8CannotUpdateTransferLockPeriod()`
- Error hash: `0x18d504ce`

:::

```solidity
error LSP8CannotUpdateTransferLockPeriod();
```

Error thrown when attempting to update the transfer lock period after it has begun.

<br/>

### LSP8CannotUseAddressZeroAsOperator

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#lsp8cannotuseaddresszeroasoperator)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Error signature: `LSP8CannotUseAddressZeroAsOperator()`
- Error hash: `0x9577b8b3`

:::

```solidity
error LSP8CannotUseAddressZeroAsOperator();
```

Reverts when trying to set the zero address as an operator.

<br/>

### LSP8CappedBalanceExceeded

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#lsp8cappedbalanceexceeded)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Error signature: `LSP8CappedBalanceExceeded(address,uint256,uint256)`
- Error hash: `0xe6bf112c`

:::

```solidity
error LSP8CappedBalanceExceeded(
  address to,
  uint256 currentBalance,
  uint256 tokenBalanceCap
);
```

Error thrown when a transfer would cause an address's NFT count to exceed the token balance cap.

#### Parameters

| Name              |   Type    | Description |
| ----------------- | :-------: | ----------- |
| `to`              | `address` | -           |
| `currentBalance`  | `uint256` | -           |
| `tokenBalanceCap` | `uint256` | -           |

<br/>

### LSP8CappedSupplyCannotMintOverCap

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#lsp8cappedsupplycannotmintovercap)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Error signature: `LSP8CappedSupplyCannotMintOverCap()`
- Error hash: `0xe8ba2291`

:::

```solidity
error LSP8CappedSupplyCannotMintOverCap();
```

_Cannot mint anymore as total supply reached the maximum cap._

Reverts when trying to mint tokens but the [`totalSupply`](#totalsupply) has reached the maximum [`tokenSupplyCap`](#tokensupplycap).

<br/>

### LSP8InvalidTransferBatch

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#lsp8invalidtransferbatch)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Error signature: `LSP8InvalidTransferBatch()`
- Error hash: `0x93a83119`

:::

```solidity
error LSP8InvalidTransferBatch();
```

Reverts when the parameters used for `transferBatch` have different lengths.

<br/>

### LSP8InvalidTransferLockPeriod

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#lsp8invalidtransferlockperiod)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Error signature: `LSP8InvalidTransferLockPeriod()`
- Error hash: `0x9e33937e`

:::

```solidity
error LSP8InvalidTransferLockPeriod();
```

Error thrown when the transfer lock period is invalid, such as when the end timestamp is earlier than the start timestamp.

<br/>

### LSP8MintDisabled

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#lsp8mintdisabled)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Error signature: `LSP8MintDisabled()`
- Error hash: `0x4d8af03d`

:::

```solidity
error LSP8MintDisabled();
```

Error thrown when attempting to mint tokens after minting has been disabled.

<br/>

### LSP8NonExistentTokenId

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#lsp8nonexistenttokenid)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Error signature: `LSP8NonExistentTokenId(bytes32)`
- Error hash: `0xae8f9a36`

:::

```solidity
error LSP8NonExistentTokenId(bytes32 tokenId);
```

Reverts when `tokenId` has not been minted.

#### Parameters

| Name      |   Type    | Description |
| --------- | :-------: | ----------- |
| `tokenId` | `bytes32` | -           |

<br/>

### LSP8NonExistingOperator

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#lsp8nonexistingoperator)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Error signature: `LSP8NonExistingOperator(address,bytes32)`
- Error hash: `0x4aa31a8c`

:::

```solidity
error LSP8NonExistingOperator(address operator, bytes32 tokenId);
```

Reverts when `operator` is not an operator for the `tokenId`.

#### Parameters

| Name       |   Type    | Description |
| ---------- | :-------: | ----------- |
| `operator` | `address` | -           |
| `tokenId`  | `bytes32` | -           |

<br/>

### LSP8NotTokenOperator

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#lsp8nottokenoperator)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Error signature: `LSP8NotTokenOperator(bytes32,address)`
- Error hash: `0x1294d2a9`

:::

```solidity
error LSP8NotTokenOperator(bytes32 tokenId, address caller);
```

Reverts when `caller` is not an allowed operator for `tokenId`.

#### Parameters

| Name      |   Type    | Description |
| --------- | :-------: | ----------- |
| `tokenId` | `bytes32` | -           |
| `caller`  | `address` | -           |

<br/>

### LSP8NotTokenOwner

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#lsp8nottokenowner)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Error signature: `LSP8NotTokenOwner(address,bytes32,address)`
- Error hash: `0x5b271ea2`

:::

```solidity
error LSP8NotTokenOwner(address tokenOwner, bytes32 tokenId, address caller);
```

Reverts when `caller` is not the `tokenOwner` of the `tokenId`.

#### Parameters

| Name         |   Type    | Description |
| ------------ | :-------: | ----------- |
| `tokenOwner` | `address` | -           |
| `tokenId`    | `bytes32` | -           |
| `caller`     | `address` | -           |

<br/>

### LSP8NotifyTokenReceiverContractMissingLSP1Interface

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#lsp8notifytokenreceivercontractmissinglsp1interface)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Error signature: `LSP8NotifyTokenReceiverContractMissingLSP1Interface(address)`
- Error hash: `0x4349776d`

:::

```solidity
error LSP8NotifyTokenReceiverContractMissingLSP1Interface(
  address tokenReceiver
);
```

Reverts if the `tokenReceiver` does not implement LSP1 when minting or transferring tokens with `bool force` set as `false`.

#### Parameters

| Name            |   Type    | Description |
| --------------- | :-------: | ----------- |
| `tokenReceiver` | `address` | -           |

<br/>

### LSP8NotifyTokenReceiverIsEOA

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#lsp8notifytokenreceiveriseoa)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Error signature: `LSP8NotifyTokenReceiverIsEOA(address)`
- Error hash: `0x03173137`

:::

```solidity
error LSP8NotifyTokenReceiverIsEOA(address tokenReceiver);
```

Reverts if the `tokenReceiver` is an EOA when minting or transferring tokens with `bool force` set as `false`.

#### Parameters

| Name            |   Type    | Description |
| --------------- | :-------: | ----------- |
| `tokenReceiver` | `address` | -           |

<br/>

### LSP8OperatorAlreadyAuthorized

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#lsp8operatoralreadyauthorized)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Error signature: `LSP8OperatorAlreadyAuthorized(address,bytes32)`
- Error hash: `0xa7626b68`

:::

```solidity
error LSP8OperatorAlreadyAuthorized(address operator, bytes32 tokenId);
```

Reverts when `operator` is already authorized for the `tokenId`.

#### Parameters

| Name       |   Type    | Description |
| ---------- | :-------: | ----------- |
| `operator` | `address` | -           |
| `tokenId`  | `bytes32` | -           |

<br/>

### LSP8RevokableFeatureDisabled

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#lsp8revokablefeaturedisabled)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Error signature: `LSP8RevokableFeatureDisabled()`
- Error hash: `0x973495bf`

:::

```solidity
error LSP8RevokableFeatureDisabled();
```

<br/>

### LSP8RevokeOperatorNotAuthorized

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#lsp8revokeoperatornotauthorized)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Error signature: `LSP8RevokeOperatorNotAuthorized(address,address,bytes32)`
- Error hash: `0x760b5acd`

:::

```solidity
error LSP8RevokeOperatorNotAuthorized(
  address caller,
  address tokenOwner,
  bytes32 tokenId
);
```

Reverts when the call to revoke operator is not authorized.

#### Parameters

| Name         |   Type    | Description |
| ------------ | :-------: | ----------- |
| `caller`     | `address` | -           |
| `tokenOwner` | `address` | -           |
| `tokenId`    | `bytes32` | -           |

<br/>

### LSP8TokenAlreadyTransferable

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#lsp8tokenalreadytransferable)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Error signature: `LSP8TokenAlreadyTransferable()`
- Error hash: `0xe8587b0b`

:::

```solidity
error LSP8TokenAlreadyTransferable();
```

Error thrown when attempting to make a token transferable that is already transferable.

<br/>

### LSP8TokenContractCannotHoldValue

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#lsp8tokencontractcannotholdvalue)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Error signature: `LSP8TokenContractCannotHoldValue()`
- Error hash: `0x61f49442`

:::

```solidity
error LSP8TokenContractCannotHoldValue();
```

_LSP8 contract cannot receive native tokens._

Error occurs when sending native tokens to the LSP8 contract without sending any data. E.g. Sending value without passing a bytes4 function selector to call a LSP17 Extension.

<br/>

### LSP8TokenIdAlreadyMinted

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#lsp8tokenidalreadyminted)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Error signature: `LSP8TokenIdAlreadyMinted(bytes32)`
- Error hash: `0x34c7b511`

:::

```solidity
error LSP8TokenIdAlreadyMinted(bytes32 tokenId);
```

Reverts when `tokenId` has already been minted.

#### Parameters

| Name      |   Type    | Description |
| --------- | :-------: | ----------- |
| `tokenId` | `bytes32` | -           |

<br/>

### LSP8TokenIdFormatNotEditable

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#lsp8tokenidformatnoteditable)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Error signature: `LSP8TokenIdFormatNotEditable()`
- Error hash: `0x3664800a`

:::

```solidity
error LSP8TokenIdFormatNotEditable();
```

Reverts when trying to edit the data key `LSP8TokenIdFormat` after the identifiable digital asset contract has been deployed. The `LSP8TokenIdFormat` data key is located inside the ERC725Y Data key-value store of the identifiable digital asset contract. It can be set only once inside the constructor/initializer when the identifiable digital asset contract is being deployed.

<br/>

### LSP8TokenIdsDataEmptyArray

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#lsp8tokenidsdataemptyarray)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Error signature: `LSP8TokenIdsDataEmptyArray()`
- Error hash: `0x80c98305`

:::

```solidity
error LSP8TokenIdsDataEmptyArray();
```

Reverts when empty arrays is passed to the function

<br/>

### LSP8TokenIdsDataLengthMismatch

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#lsp8tokenidsdatalengthmismatch)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Error signature: `LSP8TokenIdsDataLengthMismatch()`
- Error hash: `0x2fa71dfe`

:::

```solidity
error LSP8TokenIdsDataLengthMismatch();
```

Reverts when the length of the token IDs data arrays is not equal

<br/>

### LSP8TokenOwnerCannotBeOperator

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#lsp8tokenownercannotbeoperator)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Error signature: `LSP8TokenOwnerCannotBeOperator()`
- Error hash: `0x89fdad62`

:::

```solidity
error LSP8TokenOwnerCannotBeOperator();
```

Reverts when trying to authorize or revoke the token's owner as an operator.

<br/>

### LSP8TokenOwnerChanged

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#lsp8tokenownerchanged)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Error signature: `LSP8TokenOwnerChanged(bytes32,address,address)`
- Error hash: `0x5a9c31d3`

:::

```solidity
error LSP8TokenOwnerChanged(
  bytes32 tokenId,
  address oldOwner,
  address newOwner
);
```

Reverts when the token owner changed inside the [`_beforeTokenTransfer`](#_beforetokentransfer) hook.

#### Parameters

| Name       |   Type    | Description |
| ---------- | :-------: | ----------- |
| `tokenId`  | `bytes32` | -           |
| `oldOwner` | `address` | -           |
| `newOwner` | `address` | -           |

<br/>

### LSP8TransferDisabled

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#lsp8transferdisabled)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Error signature: `LSP8TransferDisabled()`
- Error hash: `0x9ade4142`

:::

```solidity
error LSP8TransferDisabled();
```

Error thrown when attempting a token transfer while transfers are disabled.

<br/>

### NoExtensionFoundForFunctionSelector

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#noextensionfoundforfunctionselector)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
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

### OwnableCannotSetZeroAddressAsOwner

:::note References

- Specification details: [**LSP-8-IdentifiableDigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-8-IdentifiableDigitalAsset.md#ownablecannotsetzeroaddressasowner)
- Solidity implementation: [`LSP8CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/presets/LSP8CustomizableTokenInit.sol)
- Error signature: `OwnableCannotSetZeroAddressAsOwner()`
- Error hash: `0x1ad8836c`

:::

```solidity
error OwnableCannotSetZeroAddressAsOwner();
```

Reverts when trying to set `address(0)` as the contract owner when deploying the contract or initializing it.

<br/>
