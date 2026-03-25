---
source: https://docs.gearbox.finance/dev/sdk-guide-typescript/sdk-guide
crawled_at: 2026-03-25T13:58:21.089747
---

The Gearbox SDK provides typed access to protocol state and operations. It wraps contract calls, handles encoding, and provides cached market data through a clean TypeScript interface.

## [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/sdk-guide\#prerequisites)    Prerequisites

- Node.js 18+

- Basic familiarity with [viemarrow-up-right](https://viem.sh/)

- Understanding of async/await patterns


## [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/sdk-guide\#what-the-sdk-provides)    What the SDK Provides

Component

Purpose

`GearboxSDK`

Main entry point with `attach()` initialization

`marketRegister`

Cached market data access

`addressProvider`

Contract discovery wrapper

Plugins

Extended functionality (AccountsPlugin, AdaptersPlugin)

Services

Credit account operations and multicall helpers

## [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/sdk-guide\#guide-structure)    Guide Structure

1. [**Setup**](https://docs.gearbox.finance/dev/sdk-guide-typescript/setup) \- Installation, SDK initialization, basic configuration

2. [**Reading Data**](https://docs.gearbox.finance/dev/sdk-guide-typescript/reading-data) \- Market queries, account state, pool data

3. [**Credit Accounts**](https://docs.gearbox.finance/dev/sdk-guide-typescript/credit-accounts) \- Account operations via services

4. [**Multicalls**](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls) \- Building and executing multicalls


## [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/sdk-guide\#when-to-use-the-sdk)    When to Use the SDK

Use Case

Recommended

Frontend applications

Yes

Analytics dashboards

Yes

Liquidation bots

Yes (or direct compressor calls)

Backend services

Yes

On-chain contracts

No (use Solidity Guide)

The SDK handles ABI management, type conversions, and caching internally. For on-chain integrations or gas-optimized bot implementations, consider the [Solidity Guide](https://docs.gearbox.finance/dev/solidity-guide/solidity-guide).

## [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/sdk-guide\#architecture-understanding)    Architecture Understanding

For conceptual background on how Gearbox works:

- [Credit Suite Architecture](https://docs.gearbox.finance/dev/concepts/credit-suite) \- How Credit Managers, Facades, and Configurators work together

- [Pool Architecture](https://docs.gearbox.finance/dev/concepts/pools) \- Lending pools and ERC-4626 compliance

- [Multicall System](https://docs.gearbox.finance/dev/concepts/multicall-system) \- How multicalls execute and validate


* * *

## [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/sdk-guide\#detailed-guides)    Detailed Guides

### [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/sdk-guide\#multicall-operations)    Multicall Operations

Complete reference for each multicall operation with TypeScript examples:

Operation

Description

[Adding Collateral](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/adding-collateral)

Transfer tokens to credit account

[Debt Management](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/debt-management)

Borrow and repay

[Updating Quotas](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/updating-quotas)

Manage collateral quotas

[Withdrawing Collateral](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/withdrawing-collateral)

Remove tokens from account

[Controlling Slippage](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/controlling-slippage)

Protect against price movement

[Making External Calls](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/making-external-calls)

Interact with DeFi protocols

[Enabling/Disabling Tokens](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/enabling-disabling-tokens)

Manage active collateral

[Updating Price Feeds](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/updating-price-feeds)

On-demand oracle updates

[Collateral Check Params](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/collateral-check-params)

Optimize health checks

[Revoke Allowances](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/revoke-allowances)

Security cleanup

See [Multicalls Overview](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls) for building and executing multicalls.

### [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/sdk-guide\#use-case-guides)    Use Case Guides

Application-specific guides for common development scenarios:

Building

Guide

Focus

Web UI / Dashboard

[Frontend Applications](https://docs.gearbox.finance/dev/sdk-guide-typescript/use-cases/frontend-applications)

Data display, real-time updates

Analytics / Indexer

[Backend Services](https://docs.gearbox.finance/dev/sdk-guide-typescript/use-cases/backend-services)

Historical data, event indexing

Liquidation Bot

[Liquidation Bots](https://docs.gearbox.finance/dev/sdk-guide-typescript/use-cases/liquidation-bots)

Monitoring, Router execution

[PreviousOverviewchevron-left](https://docs.gearbox.finance/dev) [NextSDK Setupchevron-right](https://docs.gearbox.finance/dev/sdk-guide-typescript/setup)

Last updated 2 months ago