---
source: https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls
crawled_at: 2026-03-25T13:58:21.090437
---

Detailed guides for each multicall operation in TypeScript.

> For Solidity multicall encoding, see [Multicalls](https://docs.gearbox.finance/dev/solidity-guide/multicalls).

## [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls\#why-this-section)    Why This Section?

The main [multicalls.md](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls) covers the basics: SDK service helpers, combining with raw encoding, and a complete example. This section goes deeper on each operation - when you need it, complete examples, and what can go wrong.

## [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls\#quick-reference)    Quick Reference

Operation

SDK Helper

When to Use

Guide

Add Collateral

`prepareAddCollateral()`

Deposit tokens to increase health factor

[Adding Collateral](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/adding-collateral)

Increase Debt

`prepareIncreaseDebt()`

Borrow from pool

[Debt Management](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/debt-management)

Decrease Debt

`prepareDecreaseDebt()`

Repay borrowed funds

[Debt Management](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/debt-management)

Update Quota

`prepareUpdateQuota()`

Enable/adjust quota token exposure

[Updating Quotas](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/updating-quotas)

Withdraw Collateral

`prepareWithdrawCollateral()`

Remove tokens from account

[Withdrawing Collateral](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/withdrawing-collateral)

Slippage Control

Manual encoding

Protect swaps from sandwich attacks

[Controlling Slippage](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/controlling-slippage)

External Calls

Manual encoding

Interact with Uniswap, Curve, etc.

[Making External Calls](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/making-external-calls)

Enable/Disable Token

Manual encoding

Explicit collateral management

[Enabling/Disabling Tokens](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/enabling-disabling-tokens)

Price Updates

Manual encoding

Update Pyth/Redstone feeds

[Updating Price Feeds](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/updating-price-feeds)

Check Params

Manual encoding

Optimize gas, set min health factor

[Collateral Check Params](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/collateral-check-params)

Revoke Allowances

Manual encoding

Security measure after suspicious activity

[Revoke Allowances](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/revoke-allowances)

## [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls\#page-structure)    Page Structure

Each operation guide follows the same structure:

1. **Why** \- When you need this operation

2. **What** \- What it does and how it fits the system

3. **How** \- Working TypeScript code

4. **Gotchas** \- Common mistakes and edge cases

5. **See Also** \- Related operations and Solidity reference


## [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls\#sdk-helpers-vs-manual-encoding)    SDK Helpers vs Manual Encoding

**Five operations have SDK helpers** via `createCreditAccountService`:

- `prepareAddCollateral(token, amount)`

- `prepareIncreaseDebt(amount)`

- `prepareDecreaseDebt(amount)`

- `prepareUpdateQuota(token, change, minQuota)`

- `prepareWithdrawCollateral(token, amount, to)`


**Six operations require manual encoding** with viem's `encodeFunctionData`:

- `storeExpectedBalances` / `compareBalances`

- `enableToken` / `disableToken`

- `onDemandPriceUpdate`

- `setFullCheckParams`

- `revokeAdapterAllowances`


All manual encoding uses `iCreditFacadeV300MulticallAbi` from `@gearbox-protocol/sdk`.

## [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls\#related)    Related

- [Multicalls Overview](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls) \- Basic patterns and complete example

- [Credit Accounts](https://docs.gearbox.finance/dev/sdk-guide-typescript/credit-accounts) \- Account data and services

- [Solidity Multicalls](https://docs.gearbox.finance/dev/solidity-guide/multicalls) \- On-chain implementation details


[PreviousMulticallschevron-left](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls) [NextAdding Collateralchevron-right](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/adding-collateral)

Last updated 2 months ago