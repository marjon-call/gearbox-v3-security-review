---
source: https://docs.gearbox.finance/about-gearbox/introduction/credit-account
crawled_at: 2026-03-25T13:58:21.081373
---

The Credit Account is the fundamental primitive of the Gearbox Protocol. It functions as a user-owned, isolated smart contract wallet that holds both collateral and borrowed funds, enabling leveraged execution across DeFi protocols.

### [hashtag](https://docs.gearbox.finance/about-gearbox/introduction/credit-account\#core-concept-isolated-smart-contract-wallet)    Core Concept: Isolated Smart Contract Wallet

Unlike traditional lending protocols where user collateral is siloed in a global vault, Gearbox deploys a unique smart contract for each borrower.

![](https://docs.gearbox.finance/~gitbook/image?url=https%3A%2F%2F2617978714-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252FviVygst6ymEvrLTl74w1%252Fuploads%252FD4RgaXdcKKBdmF1dYLJv%252Flegacy-lending.png%3Falt%3Dmedia%26token%3D30c6e44a-fc53-4c80-b4c4-1a2a395077af&width=768&dpr=3&quality=100&sign=16689c13&sv=2)

The Credit Account serves as a container for the user's entire position.

- **Segregated State:** Assets within the Credit Account are legally and technically distinct from the protocol's liquidity pools.

- **User Ownership:** The user retains control over the account's operations, subject only to the solvency checks enforced by the Credit Manager.

- **Portability:** Because the Credit Account is a standard smart contract, it can interact with external protocols as a distinct entity, preserving the identity of the position.


### [hashtag](https://docs.gearbox.finance/about-gearbox/introduction/credit-account\#atomic-solvency-check)    Atomic Solvency Check

The Credit Account operates on a "Check-on-Exit" architecture. The protocol does not restrict specific actions within a transaction bundle, provided the account remains solvent at the conclusion of the execution trace.

Upon the completion of any interaction (e.g., a swap or deposit), the protocol calculates the account's **Health Factor**.

- **If Health Factor > 1:** The transaction is finalized and recorded on-chain.

- **If Health Factor < 1:** The entire transaction reverts, ensuring no bad debt can be created atomically.


This mechanism allows users to perform complex, multi-step operations in a single transaction without requiring the protocol to understand the intermediate states, as long as the final state satisfies the risk parameters.

![](https://docs.gearbox.finance/~gitbook/image?url=https%3A%2F%2F2617978714-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252FviVygst6ymEvrLTl74w1%252Fuploads%252Fy2nFsmBdF5BOaDCMhSnp%252Fca-lending.png%3Falt%3Dmedia%26token%3D52ce722e-1a44-4bb4-a72c-edcade9eb5d4&width=768&dpr=3&quality=100&sign=208b604e&sv=2)

### [hashtag](https://docs.gearbox.finance/about-gearbox/introduction/credit-account\#composability-via-adapters)    Composability via Adapters

The Credit Account interacts with the external DeFi ecosystem through **Adapters**. These are lightweight contract interfaces that translate generic user intents into protocol-specific function calls.

From the perspective of an external protocol, the Credit Account appears as a standard user wallet. This enables:

1. **Native Execution:** Users interact directly with external contracts rather than through a protocol-specific abstraction layer.

2. **Programmable Credit:** Developers can compose credit logic into arbitrary workflows, treating the Credit Account as a programmable leverage module.


* * *

### [hashtag](https://docs.gearbox.finance/about-gearbox/introduction/credit-account\#learn-more)    Learn More

- **Risk Enforcement:** the logic for calculating the Health Factor and enforcing solvency is managed by the Credit Manager and Credit Facade.



  - [Credit Suite (The Strategy Module)](https://docs.gearbox.finance/about-gearbox/core-architecture/credit-suite)


- **External Interactions:** The mechanism for connecting Credit Accounts to external DeFi protocols is defined by the Adapter system.



  - [Adapters & Integrations](https://docs.gearbox.finance/about-gearbox/core-architecture/adapters-integrations)


- **Liquidity Source:** The capital borrowed by the Credit Account is sourced from the passive Liquidity Pool.



  - [Pool (The Liquidity Vault)](https://docs.gearbox.finance/about-gearbox/core-architecture/pool)


[PreviousOne Pool, Many Marketschevron-left](https://docs.gearbox.finance/about-gearbox) [NextOmni-EVM Architecturechevron-right](https://docs.gearbox.finance/about-gearbox/introduction/omni-evm-architecture)

Last updated 2 months ago