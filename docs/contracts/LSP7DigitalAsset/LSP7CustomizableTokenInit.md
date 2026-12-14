<!-- This file is auto-generated. Do not edit! -->
<!-- Check `@lukso-network/lsp-smart-contracts/CONTRIBUTING.md#solidity-code-comments` for more information. -->

# LSP7CustomizableTokenInit

:::info Standard Specifications

[`LSP-7-DigitalAsset`](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md)

:::
:::info Solidity implementation

[`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)

:::

> LSP7CustomizableTokenInit

A customizable LSP7 token that implements multiple features and uses role-based exemptions. This version of the contract is the implementation to use behind proxies. Implements [`LSP7BurnableInitAbstract`](#lsp7burnableinitabstract) to allow burning. Implements [`LSP7MintableInitAbstract`](#lsp7mintableinitabstract) to allow minting. Implements [`LSP7CappedSupplyInitAbstract`](#lsp7cappedsupplyinitabstract) to set balance caps. Implements [`LSP7CappedBalanceInitAbstract`](#lsp7cappedbalanceinitabstract) to set balance caps. Implements [`LSP7NonTransferableInitAbstract`](#lsp7nontransferableinitabstract) to restrict transfers. Implement [`LSP7RevokableInitAbstract`](#lsp7revokableinitabstract) to allow revoking tokens.

## Public Methods

Public methods are accessible externally from users, allowing interaction with this function from dApps or other smart contracts.
When marked as 'public', a method can be called both externally and internally, on the other hand, when marked as 'external', a method can only be called externally.

### constructor

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#constructor)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)

:::

```solidity
constructor();
```

_Sets the token-Metadata_

Locks the base implementation contract from being initialized.

<br/>

### fallback

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#fallback)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)

:::

```solidity
fallback(bytes calldata callData) external payable returns (bytes memory);
```

<br/>

### receive

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#receive)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)

:::

```solidity
receive() external payable;
```

<br/>

### DEFAULT_ADMIN_ROLE

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#default_admin_role)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#minter_role)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#non_transferable_bypass_role)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#revoker_role)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#uncapped_balance_role)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#authorizeoperator)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#burn)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
- Function signature: `burn(address,uint256,bytes)`
- Function selector: `0x44d17187`

:::

```solidity
function burn(address from, uint256 amount, bytes data) external nonpayable;
```

See internal [`_burn`](#_burn) function for details.

#### Parameters

| Name     |   Type    | Description |
| -------- | :-------: | ----------- |
| `from`   | `address` | -           |
| `amount` | `uint256` | -           |
| `data`   |  `bytes`  | -           |

<br/>

### decimals

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#decimals)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

### disableMinting

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#disableminting)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#disablerevokable)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#getdata)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

### getRoleAdmin

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#getroleadmin)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#getrolemember)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#getrolemembercount)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#getrolemembers)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#grantrole)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#hasrole)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

### increaseAllowance

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#increaseallowance)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

### initialize

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#initialize)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
- Function signature: `initialize(string,string,address,uint256,bool,LSP7MintableParams,LSP7CappedParams,LSP7NonTransferableParams,LSP7RevokableParams)`
- Function selector: `0x15f71630`

:::

```solidity
function initialize(
  string name_,
  string symbol_,
  address newOwner_,
  uint256 lsp4TokenType_,
  bool isNonDivisible_,
  struct LSP7MintableParams mintableParams,
  struct LSP7CappedParams cappedParams,
  struct LSP7NonTransferableParams nonTransferableParams,
  struct LSP7RevokableParams revokableParams
)
  external nonpayable;
```

#### Parameters

| Name                    |                Type                | Description |
| ----------------------- | :--------------------------------: | ----------- |
| `name_`                 |              `string`              | -           |
| `symbol_`               |              `string`              | -           |
| `newOwner_`             |             `address`              | -           |
| `lsp4TokenType_`        |             `uint256`              | -           |
| `isNonDivisible_`       |               `bool`               | -           |
| `mintableParams`        |    `struct LSP7MintableParams`     | -           |
| `cappedParams`          |     `struct LSP7CappedParams`      | -           |
| `nonTransferableParams` | `struct LSP7NonTransferableParams` | -           |
| `revokableParams`       |    `struct LSP7RevokableParams`    | -           |

<br/>

### isMintable

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#ismintable)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
- Function signature: `isMintable()`
- Function selector: `0x46b45af7`

:::

```solidity
function isMintable() external view returns (bool);
```

_Indicates whether minting is currently enabled or not._

#### Returns

| Name |  Type  | Description |
| ---- | :----: | ----------- |
| `0`  | `bool` | -           |

<br/>

### isRevokable

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#isrevokable)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#istransferable)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
- Function signature: `isTransferable()`
- Function selector: `0x2121dc75`

:::

```solidity
function isTransferable() external view returns (bool);
```

_Checks if the token is currently transferable._

Returns true if the token is currently transferable. When `nonTransferabilityEnabled` is true, this is derived from the configured lock period. When `nonTransferabilityEnabled` is false, this always returns true. Note that transfers from allowlisted addresses and burning (transfers to address(0)) is always allowed, regardless of transferability status.

#### Returns

| Name |  Type  | Description                                                                 |
| ---- | :----: | --------------------------------------------------------------------------- |
| `0`  | `bool` | A `true` or `false` boolean indicating if the token is transferable or not. |

<br/>

### makeTransferable

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#maketransferable)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
- Function signature: `makeTransferable()`
- Function selector: `0x696fd68c`

:::

:::info

The list of addresses holding the `NON_TRANSFERABLE_BYPASS_ROLE` remains populated after the non-transferable feature is switched off.

:::

```solidity
function makeTransferable() external nonpayable;
```

_Removes all transfer lock periods, enabling token transfers for non-allowlisted addresses._

Can only be called by the contract owner. Permanently disables the transfer lock feature, sets both lock periods to 0, and prevents any future lock period updates.

<br/>

### mint

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#mint)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
- Function signature: `mint(address,uint256,bool,bytes)`
- Function selector: `0x7580d920`

:::

```solidity
function mint(
  address to,
  uint256 amount,
  bool force,
  bytes data
) external nonpayable;
```

_Mints new tokens to a specified address._

Mints `amount` tokens to `to`, callable only by the contract owner. Emits a Transfer event as defined in ILSP7DigitalAsset. Reverts if `to` is the zero address or if minting is disabled.

#### Parameters

| Name     |   Type    | Description                                                                                              |
| -------- | :-------: | -------------------------------------------------------------------------------------------------------- |
| `to`     | `address` | The address to receive the minted tokens.                                                                |
| `amount` | `uint256` | The number of tokens to mint.                                                                            |
| `force`  |  `bool`   | When true, allows minting to any address; when false, requires `to` to support LSP1 UniversalReceiver.   |
| `data`   |  `bytes`  | Additional data included in the Transfer event and sent to `to`’s UniversalReceiver hook, if applicable. |

<br/>

### nonTransferabilityEnabled

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#nontransferabilityenabled)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#owner)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#renouncerole)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#revoke)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
- Function signature: `revoke(address,address,uint256,bytes)`
- Function selector: `0xf5fb0b0c`

:::

```solidity
function revoke(
  address from,
  address to,
  uint256 amount,
  bytes data
) external nonpayable;
```

_Revokes tokens from a holder and transfers them to `to`._

Can only be called by an address holding `REVOKER_ROLE`. The destination must be either the contract owner or an address holding `REVOKER_ROLE`. The original token holder will be notified via LSP1 universalReceiver.

#### Parameters

| Name     |   Type    | Description                                              |
| -------- | :-------: | -------------------------------------------------------- |
| `from`   | `address` | The address to revoke tokens from.                       |
| `to`     | `address` | The address receiving the revoked tokens.                |
| `amount` | `uint256` | The amount of tokens to revoke.                          |
| `data`   |  `bytes`  | Additional data to include in the transfer notification. |

<br/>

### revokeOperator

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#revokeoperator)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

### revokeRole

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#revokerole)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#rolesof)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#setdata)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

### setRoleAdmin

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#setroleadmin)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#supportsinterface)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#tokenbalancecap)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
- Function signature: `tokenBalanceCap()`
- Function selector: `0xd1ca0188`

:::

```solidity
function tokenBalanceCap() external view returns (uint256);
```

_Retrieves the maximum token balance allowed per address._

Returns the immutable balance cap set during contract deployment.

#### Returns

| Name |   Type    | Description                                               |
| ---- | :-------: | --------------------------------------------------------- |
| `0`  | `uint256` | The maximum token balance allowed for any single address. |

<br/>

### tokenSupplyCap

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#tokensupplycap)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
- Function signature: `tokenSupplyCap()`
- Function selector: `0x52058d8a`

:::

```solidity
function tokenSupplyCap() external view returns (uint256);
```

_Returns the token supply cap._

If minting is enabled, returns the configured supply cap defining the maximum amount of tokens that can be minted. If minting is disabled, returns the current total supply as the effective cap (no more tokens can be created).

#### Returns

| Name |   Type    | Description                                                  |
| ---- | :-------: | ------------------------------------------------------------ |
| `0`  | `uint256` | The maximum number of tokens that can exist in the contract. |

<br/>

### totalSupply

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#totalsupply)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

### transferLockEnd

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#transferlockend)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#transferlockstart)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#transferownership)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#updatetransferlockperiod)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

### \_\_LSP7CustomizableToken_init

```solidity
function __LSP7CustomizableToken_init(
  string name_,
  string symbol_,
  address newOwner_,
  uint256 lsp4TokenType_,
  bool isNonDivisible_,
  struct LSP7MintableParams mintableParams,
  struct LSP7CappedParams cappedParams,
  struct LSP7NonTransferableParams nonTransferableParams,
  struct LSP7RevokableParams revokableParams
) internal nonpayable;
```

_Initializes the token with name, symbol, owner, and customizable features._

Sets up minting, balance cap, transfer restrictions, allowlist, and supply cap. Mints initial tokens if specified. Reverts if initialMintAmount\_ exceeds tokenSupplyCap. Inherits constructor logic from parent contracts.

#### Parameters

| Name                    |                Type                | Description                                                                         |
| ----------------------- | :--------------------------------: | ----------------------------------------------------------------------------------- |
| `name_`                 |              `string`              | The name of the token.                                                              |
| `symbol_`               |              `string`              | The symbol of the token.                                                            |
| `newOwner_`             |             `address`              | The initial owner of the token, added to the allowlist.                             |
| `lsp4TokenType_`        |             `uint256`              | The LSP4 token type (e.g., 0 for token).                                            |
| `isNonDivisible_`       |               `bool`               | True if the token is non-divisible (e.g., for NDTs).                                |
| `mintableParams`        |    `struct LSP7MintableParams`     | Deployment configuration for minting feature (see above).                           |
| `cappedParams`          |     `struct LSP7CappedParams`      | Deployment configuration for capped balance and capped supply features (see above). |
| `nonTransferableParams` | `struct LSP7NonTransferableParams` | Deployment configuration for non-transferable feature (see above).                  |
| `revokableParams`       |    `struct LSP7RevokableParams`    | Deployment configuration for revokable feature (see above).                         |

<br/>

### \_nonTransferableCheck

```solidity
function _nonTransferableCheck(
  address from,
  address to,
  uint256 amount,
  bool force,
  bytes data
) internal nonpayable;
```

Override to bypass the non transferable check when revokers revoke users' tokens.

#### Parameters

| Name     |   Type    | Description |
| -------- | :-------: | ----------- |
| `from`   | `address` | -           |
| `to`     | `address` | -           |
| `amount` | `uint256` | -           |
| `force`  |  `bool`   | -           |
| `data`   |  `bytes`  | -           |

<br/>

### \_tokenBalanceCapCheck

```solidity
function _tokenBalanceCapCheck(
  address from,
  address to,
  uint256 amount,
  bool force,
  bytes data
) internal nonpayable;
```

Override to bypass the token balance cap check when revokers revoke users' tokens.

#### Parameters

| Name     |   Type    | Description |
| -------- | :-------: | ----------- |
| `from`   | `address` | -           |
| `to`     | `address` | -           |
| `amount` | `uint256` | -           |
| `force`  |  `bool`   | -           |
| `data`   |  `bytes`  | -           |

<br/>

### \_mint

```solidity
function _mint(
  address to,
  uint256 amount,
  bool force,
  bytes data
) internal nonpayable;
```

Overridden function to allow minting only if:

- the minting feature is enabled, from [`LSP7MintableInitAbstract`](#lsp7mintableinitabstract)

- the total amount of tokens does not exceed the capped supply after minting, from [`LSP7CappedSupplyInitAbstract`](#lsp7cappedsupplyinitabstract)

#### Parameters

| Name     |   Type    | Description |
| -------- | :-------: | ----------- |
| `to`     | `address` | -           |
| `amount` | `uint256` | -           |
| `force`  |  `bool`   | -           |
| `data`   |  `bytes`  | -           |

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

_Hook called before a token transfer to enforce restrictions._

Combines checks from [`LSP7CappedBalanceInitAbstract`](#lsp7cappedbalanceinitabstract) and [`LSP7NonTransferableInitAbstract`](#lsp7nontransferableinitabstract).

- Bypasses [`LSP7NonTransferableInitAbstract`](#lsp7nontransferableinitabstract) checks for senders (`from`) holding the `NON_TRANSFERABLE_BYPASS_ROLE` role.

- Bypasses [`LSP7CappedBalanceInitAbstract`](#lsp7cappedbalanceinitabstract) checks for recipients (`to`) holding the `UNCAPPED_BALANCE_ROLE` role.

- Allows minting (from address(0)) and burning to address(0) regardless of restrictions.

#### Parameters

| Name     |   Type    | Description                             |
| -------- | :-------: | --------------------------------------- |
| `from`   | `address` | The address sending the tokens.         |
| `to`     | `address` | The address receiving the tokens.       |
| `amount` | `uint256` | The amount of tokens being transferred. |
| `force`  |  `bool`   | Whether to force the transfer.          |
| `data`   |  `bytes`  | Additional data for the transfer.       |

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

### \_\_LSP7Revokable_init

```solidity
function __LSP7Revokable_init(
  string name_,
  string symbol_,
  address newOwner_,
  uint256 lsp4TokenType_,
  bool isNonDivisible_,
  bool isRevokable_
) internal nonpayable;
```

_Initializes the LSP7Revokable contract with base token params._

Initializes the LSP7DigitalAsset base contract.

#### Parameters

| Name              |   Type    | Description                                       |
| ----------------- | :-------: | ------------------------------------------------- |
| `name_`           | `string`  | The name of the token.                            |
| `symbol_`         | `string`  | The symbol of the token.                          |
| `newOwner_`       | `address` | The owner of the contract (implicitly a revoker). |
| `lsp4TokenType_`  | `uint256` | The token type (see LSP4).                        |
| `isNonDivisible_` |  `bool`   | Whether the token is non-divisible.               |
| `isRevokable_`    |  `bool`   | Whether token revocation is enabled.              |

<br/>

### \_\_LSP7Revokable_init_unchained

```solidity
function __LSP7Revokable_init_unchained(bool isRevokable_) internal nonpayable;
```

_Unchained initializer for LSP7Revokable._

#### Parameters

| Name           |  Type  | Description |
| -------------- | :----: | ----------- |
| `isRevokable_` | `bool` | -           |

<br/>

### \_\_LSP7NonTransferable_init

```solidity
function __LSP7NonTransferable_init(
  string name_,
  string symbol_,
  address newOwner_,
  uint256 lsp4TokenType_,
  bool isNonDivisible_,
  uint256 transferLockStart_,
  uint256 transferLockEnd_
) internal nonpayable;
```

_Initializes the LSP7NonTransferable contract with base token params, allowlist, and transfer settings._

Initializes the LSP7Allowlist (which initializes LSP7DigitalAsset) and sets the lock period.

#### Parameters

| Name                 |   Type    | Description                                                    |
| -------------------- | :-------: | -------------------------------------------------------------- |
| `name_`              | `string`  | The name of the token.                                         |
| `symbol_`            | `string`  | The symbol of the token.                                       |
| `newOwner_`          | `address` | The owner of the contract, added to the allowlist.             |
| `lsp4TokenType_`     | `uint256` | The token type (see LSP4).                                     |
| `isNonDivisible_`    |  `bool`   | Whether the token is non-divisible.                            |
| `transferLockStart_` | `uint256` | The start timestamp of the transfer lock period, 0 to disable. |
| `transferLockEnd_`   | `uint256` | The end timestamp of the transfer lock period, 0 to disable.   |

<br/>

### \_\_LSP7NonTransferable_init_unchained

```solidity
function __LSP7NonTransferable_init_unchained(
  uint256 transferLockStart_,
  uint256 transferLockEnd_
) internal nonpayable;
```

_Unchained initializer for the lock period._

#### Parameters

| Name                 |   Type    | Description                                                    |
| -------------------- | :-------: | -------------------------------------------------------------- |
| `transferLockStart_` | `uint256` | The start timestamp of the transfer lock period, 0 to disable. |
| `transferLockEnd_`   | `uint256` | The end timestamp of the transfer lock period, 0 to disable.   |

<br/>

### \_\_LSP7CappedBalance_init

```solidity
function __LSP7CappedBalance_init(
  string name_,
  string symbol_,
  address newOwner_,
  uint256 lsp4TokenType_,
  bool isNonDivisible_,
  uint256 tokenBalanceCap_
) internal nonpayable;
```

_Initializes the LSP7CappedBalance contract with base token params, balance cap per address, and `UNCAPPED_BALANCE_ROLE` exemptions for token contract `owner()`, `address(0)` and `0x...dead` addresses (for burning)._

#### Parameters

| Name               |   Type    | Description                                           |
| ------------------ | :-------: | ----------------------------------------------------- |
| `name_`            | `string`  | The name of the token.                                |
| `symbol_`          | `string`  | The symbol of the token.                              |
| `newOwner_`        | `address` | The owner of the contract, added to the allowlist.    |
| `lsp4TokenType_`   | `uint256` | The token type (see LSP4).                            |
| `isNonDivisible_`  |  `bool`   | Whether the token is non-divisible.                   |
| `tokenBalanceCap_` | `uint256` | The maximum balance per address in wei, 0 to disable. |

<br/>

### \_\_LSP7CappedBalance_init_unchained

```solidity
function __LSP7CappedBalance_init_unchained(
  uint256 tokenBalanceCap_
) internal nonpayable;
```

_Unchained initializer for the token balance cap._

Sets the balance cap. If set, grants the initial uncapped balance role exemption to the contract owner.

#### Parameters

| Name               |   Type    | Description                                                                 |
| ------------------ | :-------: | --------------------------------------------------------------------------- |
| `tokenBalanceCap_` | `uint256` | The maximum balance allowed per token holder (in wei). Set to 0 to disable. |

<br/>

### \_\_LSP7CappedSupply_init

```solidity
function __LSP7CappedSupply_init(
  string name_,
  string symbol_,
  address newOwner_,
  uint256 lsp4TokenType_,
  bool isNonDivisible_,
  uint256 tokenSupplyCap_
) internal nonpayable;
```

_Initializes the LSP7CappedSupply contract with base token params and supply cap._

Initializes the LSP7DigitalAsset base and sets the maximum token supply cap.

#### Parameters

| Name              |   Type    | Description                                    |
| ----------------- | :-------: | ---------------------------------------------- |
| `name_`           | `string`  | The name of the token.                         |
| `symbol_`         | `string`  | The symbol of the token.                       |
| `newOwner_`       | `address` | The owner of the contract.                     |
| `lsp4TokenType_`  | `uint256` | The token type (see LSP4).                     |
| `isNonDivisible_` |  `bool`   | Whether the token is non-divisible.            |
| `tokenSupplyCap_` | `uint256` | The maximum total supply in wei, 0 to disable. |

<br/>

### \_\_LSP7CappedSupply_init_unchained

```solidity
function __LSP7CappedSupply_init_unchained(
  uint256 tokenSupplyCap_
) internal nonpayable;
```

_Unchained initializer for the token supply cap._

Sets the maximum token supply cap.

#### Parameters

| Name              |   Type    | Description                                    |
| ----------------- | :-------: | ---------------------------------------------- |
| `tokenSupplyCap_` | `uint256` | The maximum total supply in wei, 0 to disable. |

<br/>

### \_tokenSupplyCapCheck

```solidity
function _tokenSupplyCapCheck(
  address,
  uint256 amount,
  bool,
  bytes
) internal nonpayable;
```

Checks if minting `amount` of tokens would exceed the token supply cap.

#### Parameters

| Name     |   Type    | Description |
| -------- | :-------: | ----------- |
| ``       | `address` | -           |
| `amount` | `uint256` | -           |
| ``       |  `bool`   | -           |
| ``       |  `bytes`  | -           |

<br/>

### \_\_LSP7Mintable_init

:::info

If `mintable_` is set to `true` then it can be disabled using `disableMinting()` function later on.

:::

```solidity
function __LSP7Mintable_init(
  string name_,
  string symbol_,
  address newOwner_,
  uint256 lsp4TokenType_,
  bool isNonDivisible_,
  bool mintable_
) internal nonpayable;
```

_Initializes the LSP7Mintable contract with base token params and minting status._

Initializes the LSP7DigitalAsset base and sets the minting status.

#### Parameters

| Name              |   Type    | Description                                                           |
| ----------------- | :-------: | --------------------------------------------------------------------- |
| `name_`           | `string`  | The name of the token.                                                |
| `symbol_`         | `string`  | The symbol of the token.                                              |
| `newOwner_`       | `address` | The owner of the contract.                                            |
| `lsp4TokenType_`  | `uint256` | The token type (see LSP4).                                            |
| `isNonDivisible_` |  `bool`   | Whether the token is non-divisible.                                   |
| `mintable_`       |  `bool`   | True to enable minting after deployment, false to disable it forever. |

<br/>

### \_\_LSP7Mintable_init_unchained

```solidity
function __LSP7Mintable_init_unchained(bool mintable_) internal nonpayable;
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

Standalone initializer. Only grants DEFAULT_ADMIN_ROLE to the owner. Use when the LSP7 base is already initialized through another path.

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

### \_update

:::info

All customizations to transfers, mints, and burns should be done by overriding this function.

:::

```solidity
function _update(
  address from,
  address to,
  uint256 amount,
  bool force,
  bytes data
) internal nonpayable;
```

Transfers `amount` of tokens from `from` to `to`. Alternatively mints or burns `amount` of tokens if `from` or `to` is the zero address.

<blockquote>

**Emitted events:**

- [`Transfer`](#transfer) event.

</blockquote>

#### Parameters

| Name     |   Type    | Description |
| -------- | :-------: | ----------- |
| `from`   | `address` | -           |
| `to`     | `address` | -           |
| `amount` | `uint256` | -           |
| `force`  |  `bool`   | -           |
| `data`   |  `bytes`  | -           |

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
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#initialized)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#mintingstatuschanged)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#operatorauthorizationchanged)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#revokablestatuschanged)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#roleadminchanged)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#rolegranted)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#rolerevoked)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

### TokenRevoked

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#tokenrevoked)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
- Event signature: `TokenRevoked(address,address,address,uint256,bytes)`
- Event topic hash: `0xc79ed966fe53e80f30edef56e9886c915a5998e4d6657f8bce72164709670388`

:::

```solidity
event TokenRevoked(
  address indexed revoker,
  address indexed from,
  address indexed to,
  uint256 amount,
  bytes data
);
```

Emitted when tokens are revoked from a holder.

#### Parameters

| Name                    |   Type    | Description |
| ----------------------- | :-------: | ----------- |
| `revoker` **`indexed`** | `address` | -           |
| `from` **`indexed`**    | `address` | -           |
| `to` **`indexed`**      | `address` | -           |
| `amount`                | `uint256` | -           |
| `data`                  |  `bytes`  | -           |

<br/>

### Transfer

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#transfer)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

### TransferLockPeriodChanged

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#transferlockperiodchanged)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#accesscontrolbadconfirmation)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
- Error signature: `AccessControlBadConfirmation()`
- Error hash: `0x6697b232`

:::

```solidity
error AccessControlBadConfirmation();
```

Reverts when the caller of the `renounceRole` function is not the expected one. NOTE: Do not confuse with [`AccessControlUnauthorizedAccount`](#accesscontrolunauthorizedaccount).

<br/>

### AccessControlCannotSetAdminForDefaultAdminRole

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#accesscontrolcannotsetadminfordefaultadminrole)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#accesscontrolunauthorizedaccount)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#erc725y_datakeysvaluesemptyarray)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

### LSP7CannotUpdateTransferLockPeriod

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#lsp7cannotupdatetransferlockperiod)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
- Error signature: `LSP7CannotUpdateTransferLockPeriod()`
- Error hash: `0x2561c3fe`

:::

```solidity
error LSP7CannotUpdateTransferLockPeriod();
```

Error thrown when attempting to update the transfer lock period after it has begun.

<br/>

### LSP7CannotUseAddressZeroAsOperator

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#lsp7cannotuseaddresszeroasoperator)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
- Error signature: `LSP7CannotUseAddressZeroAsOperator()`
- Error hash: `0x6355e766`

:::

```solidity
error LSP7CannotUseAddressZeroAsOperator();
```

reverts when trying to set the zero address as an operator.

<br/>

### LSP7CappedBalanceExceeded

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#lsp7cappedbalanceexceeded)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
- Error signature: `LSP7CappedBalanceExceeded(address,uint256,uint256,uint256)`
- Error hash: `0x8eb9dd52`

:::

```solidity
error LSP7CappedBalanceExceeded(
  address to,
  uint256 tranferAmount,
  uint256 balanceOf,
  uint256 tokenBalanceCap
);
```

Error thrown when a transfer would cause an address's balance to exceed the token balance cap.

#### Parameters

| Name              |   Type    | Description |
| ----------------- | :-------: | ----------- |
| `to`              | `address` | -           |
| `tranferAmount`   | `uint256` | -           |
| `balanceOf`       | `uint256` | -           |
| `tokenBalanceCap` | `uint256` | -           |

<br/>

### LSP7CappedSupplyCannotMintOverCap

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#lsp7cappedsupplycannotmintovercap)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
- Error signature: `LSP7CappedSupplyCannotMintOverCap()`
- Error hash: `0xeacbf0d1`

:::

```solidity
error LSP7CappedSupplyCannotMintOverCap();
```

_Cannot mint anymore as total supply reached the maximum cap._

Reverts when trying to mint tokens but the [`totalSupply`](#totalsupply) has reached the maximum [`tokenSupplyCap`](#tokensupplycap).

<br/>

### LSP7DecreaseAllowanceNotAuthorized

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#lsp7decreaseallowancenotauthorized)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
- Error signature: `LSP7InvalidTransferBatch()`
- Error hash: `0x263eee8d`

:::

```solidity
error LSP7InvalidTransferBatch();
```

reverts when the array parameters used in [`transferBatch`](#transferbatch) have different lengths.

<br/>

### LSP7InvalidTransferLockPeriod

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#lsp7invalidtransferlockperiod)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
- Error signature: `LSP7InvalidTransferLockPeriod()`
- Error hash: `0xd41cc2a8`

:::

```solidity
error LSP7InvalidTransferLockPeriod();
```

Error thrown when the transfer lock period is invalid, such as when the end timestamp is earlier than the start timestamp.

<br/>

### LSP7MintDisabled

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#lsp7mintdisabled)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
- Error signature: `LSP7MintDisabled()`
- Error hash: `0xe6334421`

:::

```solidity
error LSP7MintDisabled();
```

Error thrown when attempting to mint tokens after minting has been disabled.

<br/>

### LSP7NotifyTokenReceiverContractMissingLSP1Interface

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#lsp7notifytokenreceivercontractmissinglsp1interface)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

### LSP7RevokableFeatureDisabled

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#lsp7revokablefeaturedisabled)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
- Error signature: `LSP7RevokableFeatureDisabled()`
- Error hash: `0x3aeb5e9f`

:::

```solidity
error LSP7RevokableFeatureDisabled();
```

<br/>

### LSP7RevokeOperatorNotAuthorized

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#lsp7revokeoperatornotauthorized)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

### LSP7TokenAlreadyTransferable

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#lsp7tokenalreadytransferable)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
- Error signature: `LSP7TokenAlreadyTransferable()`
- Error hash: `0xc99ae814`

:::

```solidity
error LSP7TokenAlreadyTransferable();
```

Error thrown when attempting to make a token transferable that is already transferable.

<br/>

### LSP7TokenContractCannotHoldValue

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#lsp7tokencontractcannotholdvalue)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
- Error signature: `LSP7TokenOwnerCannotBeOperator()`
- Error hash: `0xdab75047`

:::

```solidity
error LSP7TokenOwnerCannotBeOperator();
```

reverts when trying to authorize or revoke the token's owner as an operator.

<br/>

### LSP7TransferDisabled

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#lsp7transferdisabled)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
- Error signature: `LSP7TransferDisabled()`
- Error hash: `0x2077e686`

:::

```solidity
error LSP7TransferDisabled();
```

Error thrown when attempting a token transfer while transfers are disabled.

<br/>

### NoExtensionFoundForFunctionSelector

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#noextensionfoundforfunctionselector)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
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

### OwnableCannotSetZeroAddressAsOwner

:::note References

- Specification details: [**LSP-7-DigitalAsset**](https://github.com/lukso-network/LIPs/blob/main/LSPs/LSP-7-DigitalAsset.md#ownablecannotsetzeroaddressasowner)
- Solidity implementation: [`LSP7CustomizableTokenInit.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp7-contracts/contracts/presets/LSP7CustomizableTokenInit.sol)
- Error signature: `OwnableCannotSetZeroAddressAsOwner()`
- Error hash: `0x1ad8836c`

:::

```solidity
error OwnableCannotSetZeroAddressAsOwner();
```

Reverts when trying to set `address(0)` as the contract owner when deploying the contract or initializing it.

<br/>
