# validators

This project is a simple Solidity learning example that demonstrates different ways to validate access conditions in a smart contract. It focuses on checking whether `msg.sender` matches an administrator address using `revert`, `require`, and custom errors.

## Project Purpose

The goal of this project is educational. It helps illustrate how Solidity handles validation logic and transaction reverts through different patterns that are commonly used in real smart contracts.

## Project Structure

```text
validators/
|- contracts/
|  |- RequireTest.sol
|- .gitignore
`- readme.md
```

## Smart Contract

The main contract is [`contracts/RequireTest.sol`](./contracts/RequireTest.sol).

The contract includes:

- A public `admin` address stored at deployment
- A constructor that sets the administrator
- A validation function using plain `revert()`
- A validation function using `require(...)`
- A validation function using a custom error

## Solidity Version

The contract uses:

```solidity
pragma solidity 0.8.24;
```

Use compiler version `0.8.24`.

## Contract Overview

When the contract is deployed, an admin address is provided to the constructor:

```solidity
constructor(address admin_)
```

That address is stored in the `admin` state variable and used later to validate permissions.

## Validation Methods

### 1. `checkAdmin()`

This function uses a manual `if` statement with `revert()`:

```solidity
if (msg.sender != admin) revert();
```

Behavior:

- Succeeds only if the caller is the admin
- Reverts without a message if the caller is not the admin

### 2. `checkAdminRequire()`

This function uses `require(...)`:

```solidity
require(msg.sender == admin, "Msg.sender is not admin");
```

Behavior:

- Succeeds only if the caller is the admin
- Reverts with a readable error message if the caller is not the admin

### 3. `checkAdminCustomErrors()`

This function uses a custom Solidity error:

```solidity
if (msg.sender != admin) revert SenderNotAdmin(msg.sender);
```

Behavior:

- Succeeds only if the caller is the admin
- Reverts with a custom error containing the caller address
- Is generally more gas-efficient than long revert strings

## Custom Error

The contract defines:

```solidity
error SenderNotAdmin(address);
```

This custom error can provide structured revert data and is a recommended modern Solidity pattern for many validation cases.

## How to Use in Remix

1. Open [Remix IDE](https://remix.ethereum.org/).
2. Create or open a workspace.
3. Add the file `contracts/RequireTest.sol`.
4. Open the **Solidity Compiler** tab.
5. Select compiler version `0.8.24`.
6. Compile `RequireTest.sol`.
7. Open the **Deploy & Run Transactions** tab.
8. Deploy the contract with an admin address as constructor input.
9. Call the validation functions from:
   - the admin account
   - a different account
10. Compare how each function behaves when the caller is unauthorized.

## What You Can Learn From This Project

- How access validation works in Solidity
- The difference between `revert()` and `require(...)`
- How custom errors improve clarity and gas efficiency
- How `msg.sender` is used for permission checks

## Notes

- This project is for learning purposes only.
- It is a minimal example and does not implement a full access control system.
- It is useful for understanding revert behavior before moving to patterns such as `Ownable` or role-based access control.

## License

This project uses the license declared in the source code:

`LGPL-3.0-only`
