---
source: https://docs.gearbox.finance/dev/solidity-guide/use-cases
crawled_at: 2026-03-25T13:58:21.096164
---

Practical guides for common Solidity integration patterns with Gearbox.

## [hashtag](https://docs.gearbox.finance/dev/solidity-guide/use-cases\#available-guides)    Available Guides

Use Case

Description

Guide

Adapter Development

Build adapters to integrate new DeFi protocols with Gearbox

[Adapter Development](https://docs.gearbox.finance/dev/solidity-guide/use-cases/adapter-development)

Protocol Integration

Build protocols that compose with Gearbox Credit Accounts

[Protocol Integration](https://docs.gearbox.finance/dev/solidity-guide/use-cases/protocol-integration)

Core Extension

Extend Gearbox core contracts (advanced)

[Core Extension](https://docs.gearbox.finance/dev/solidity-guide/use-cases/core-extension)

Liquidation Bots

Build on-chain liquidation contracts with keeper automation

[Liquidation Bots](https://docs.gearbox.finance/dev/solidity-guide/use-cases/liquidation-bots)

## [hashtag](https://docs.gearbox.finance/dev/solidity-guide/use-cases\#choosing-your-path)    Choosing Your Path

### [hashtag](https://docs.gearbox.finance/dev/solidity-guide/use-cases\#adapter-development)    Adapter Development

Choose this path if you want to:

- Add a new DeFi protocol (DEX, lending, yield) to Gearbox

- Enable Credit Accounts to interact with your protocol

- Become part of the Gearbox ecosystem


Adapters are the bridge between Credit Accounts and external protocols. They enforce security constraints while translating calls to protocol-specific interfaces.

### [hashtag](https://docs.gearbox.finance/dev/solidity-guide/use-cases\#protocol-integration)    Protocol Integration

Choose this path if you want to:

- Build a smart contract that uses Gearbox Credit Accounts

- Create automated strategies on top of Gearbox

- Compose Gearbox with your own protocol logic


Protocol integrations call Gearbox from the outside, building multicalls and executing operations programmatically.

### [hashtag](https://docs.gearbox.finance/dev/solidity-guide/use-cases\#core-extension)    Core Extension

Choose this path if you want to:

- Extend Gearbox core functionality (CreditManager, Pool, etc.)

- Build custom contract logic that inherits from core contracts

- Implement advanced customizations requiring deep protocol knowledge


This is an advanced path requiring thorough understanding of Gearbox internals, security considerations, and upgrade patterns.

## [hashtag](https://docs.gearbox.finance/dev/solidity-guide/use-cases\#prerequisites)    Prerequisites

All paths require:

- Solidity 0.8.x experience

- Understanding of the [Multicall System](https://docs.gearbox.finance/dev/concepts/multicall-system)

- Familiarity with [Credit Accounts](https://docs.gearbox.finance/dev/solidity-guide/credit-accounts)


## [hashtag](https://docs.gearbox.finance/dev/solidity-guide/use-cases\#related)    Related

- [Multicalls](https://docs.gearbox.finance/dev/solidity-guide/multicalls) \- Core encoding patterns

- [Multicall Operations](https://docs.gearbox.finance/dev/solidity-guide/multicalls/multicalls) \- Individual operation guides

- [Credit Accounts](https://docs.gearbox.finance/dev/solidity-guide/credit-accounts) \- Contract discovery and core interfaces


[PreviousPool Operationschevron-left](https://docs.gearbox.finance/dev/solidity-guide/pool-operations) [NextAdapter Developmentchevron-right](https://docs.gearbox.finance/dev/solidity-guide/use-cases/adapter-development)

Last updated 1 month ago