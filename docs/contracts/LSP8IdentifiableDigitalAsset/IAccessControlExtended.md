<!-- This file is auto-generated. Do not edit! -->
<!-- Check `@lukso-network/lsp-smart-contracts/CONTRIBUTING.md#solidity-code-comments` for more information. -->

# IAccessControlExtended

:::info Solidity implementation

[`IAccessControlExtended.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/IAccessControlExtended.sol)

:::

> IAccessControlExtended

Interface extending IAccessControlEnumerable with reverse role lookups and function to set admin role for a given role. Inherits all functions from [`IAccessControl`](#iaccesscontrol) and [`IAccessControlEnumerable`](#iaccesscontrolenumerable).

## Public Methods

Public methods are accessible externally from users, allowing interaction with this function from dApps or other smart contracts.
When marked as 'public', a method can be called both externally and internally, on the other hand, when marked as 'external', a method can only be called externally.

### getRoleAdmin

:::note References

- Solidity implementation: [`IAccessControlExtended.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/IAccessControlExtended.sol)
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

- Solidity implementation: [`IAccessControlExtended.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/IAccessControlExtended.sol)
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

- Solidity implementation: [`IAccessControlExtended.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/IAccessControlExtended.sol)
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

- Solidity implementation: [`IAccessControlExtended.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/IAccessControlExtended.sol)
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

- Solidity implementation: [`IAccessControlExtended.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/IAccessControlExtended.sol)
- Function signature: `grantRole(bytes32,address)`
- Function selector: `0x2f2ff15d`

:::

```solidity
function grantRole(bytes32 role, address account) external nonpayable;
```

Grants `role` to `account`. If `account` had not been already granted `role`, emits a [`RoleGranted`](#rolegranted) event. Requirements:

- the caller must have `role`'s admin role.

#### Parameters

| Name      |   Type    | Description |
| --------- | :-------: | ----------- |
| `role`    | `bytes32` | -           |
| `account` | `address` | -           |

<br/>

### hasRole

:::note References

- Solidity implementation: [`IAccessControlExtended.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/IAccessControlExtended.sol)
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

### renounceRole

:::note References

- Solidity implementation: [`IAccessControlExtended.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/IAccessControlExtended.sol)
- Function signature: `renounceRole(bytes32,address)`
- Function selector: `0x36568abe`

:::

```solidity
function renounceRole(bytes32 role, address account) external nonpayable;
```

Revokes `role` from the calling account. Roles are often managed via [`grantRole`](#grantrole) and [`revokeRole`](#revokerole): this function's purpose is to provide a mechanism for accounts to lose their privileges if they are compromised (such as when a trusted device is misplaced). If the calling account had been granted `role`, emits a [`RoleRevoked`](#rolerevoked) event. Requirements:

- the caller must be `account`.

#### Parameters

| Name      |   Type    | Description |
| --------- | :-------: | ----------- |
| `role`    | `bytes32` | -           |
| `account` | `address` | -           |

<br/>

### revokeRole

:::note References

- Solidity implementation: [`IAccessControlExtended.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/IAccessControlExtended.sol)
- Function signature: `revokeRole(bytes32,address)`
- Function selector: `0xd547741f`

:::

```solidity
function revokeRole(bytes32 role, address account) external nonpayable;
```

Revokes `role` from `account`. If `account` had been granted `role`, emits a [`RoleRevoked`](#rolerevoked) event. Requirements:

- the caller must have `role`'s admin role.

#### Parameters

| Name      |   Type    | Description |
| --------- | :-------: | ----------- |
| `role`    | `bytes32` | -           |
| `account` | `address` | -           |

<br/>

### rolesOf

:::note References

- Solidity implementation: [`IAccessControlExtended.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/IAccessControlExtended.sol)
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

### setRoleAdmin

:::note References

- Solidity implementation: [`IAccessControlExtended.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/IAccessControlExtended.sol)
- Function signature: `setRoleAdmin(bytes32,bytes32)`
- Function selector: `0x1e4e0091`

:::

```solidity
function setRoleAdmin(bytes32 role, bytes32 adminRole) external nonpayable;
```

_Sets a new admin role for `role`._

#### Parameters

| Name        |   Type    | Description                                        |
| ----------- | :-------: | -------------------------------------------------- |
| `role`      | `bytes32` | The role identifier being configured.              |
| `adminRole` | `bytes32` | The role that will become the new admin of `role`. |

<br/>

## Events

### RoleAdminChanged

:::note References

- Solidity implementation: [`IAccessControlExtended.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/IAccessControlExtended.sol)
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

- Solidity implementation: [`IAccessControlExtended.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/IAccessControlExtended.sol)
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

- Solidity implementation: [`IAccessControlExtended.sol`](https://github.com/lukso-network/lsp-smart-contracts/tree/main/packages/lsp8-contracts/contracts/extensions/AccessControlExtended/IAccessControlExtended.sol)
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
