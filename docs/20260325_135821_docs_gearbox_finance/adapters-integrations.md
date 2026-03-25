---
source: https://docs.gearbox.finance/about-gearbox/core-architecture/adapters-integrations
crawled_at: 2026-03-25T13:58:21.082498
---

A Credit Account is a secure "Container." By default, it cannot interact with the outside world because the protocol cannot guarantee the safety of external smart contracts.

**Adapters** are the solution. They are specialized "Translation Contracts" that allow Credit Accounts to interact with specific DeFi protocols (like Uniswap, Curve, or Lido) while maintaining the strict solvency checks required by Gearbox.

### [hashtag](https://docs.gearbox.finance/about-gearbox/core-architecture/adapters-integrations\#modular-execution-purpose-optimized-ux)    Modular Execution: Purpose-Optimized UX

Gearbox’s modular architecture unifies credit and execution.

- **The Core Layer:** Provides the capital and enforces solvency (Health Factor).

- **The Adapter Layer:** Extends this base with purpose-specific execution rules.


This allows Curators to design Financial Products tailored for specific use cases. One product might be optimized for **Prediction Markets** (interacting with order books), while another is optimized for **Yield Farming** (interacting with vaults).

![](https://docs.gearbox.finance/~gitbook/image?url=https%3A%2F%2F2617978714-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252FviVygst6ymEvrLTl74w1%252Fuploads%252FhQLN7dH79qXCitwA9nSM%252Fimage.png%3Falt%3Dmedia%26token%3Da068d32f-d368-499c-a7d5-0f7ee12ce2b3&width=768&dpr=3&quality=100&sign=965b9485&sv=2)

### [hashtag](https://docs.gearbox.finance/about-gearbox/core-architecture/adapters-integrations\#the-security-problem-unrestricted-execution)    The Security Problem: Unrestricted Execution

A Credit Account holds leveraged funds. If users could interact directly with any smart contract, they could exploit complex DeFi mechanics to bypass solvency checks.

**How Adapters Fix This:**
Adapters act as a **Sanitized Interface**. They restrict interactions to a specific, pre-defined set of functions that have been audited for safety.

1. **Function Whitelisting:** Users cannot call `any` function on Uniswap; they can only call the specific `swap` functions defined in the Adapter.

2. **Result Verification:** The Adapter ensures that the outcome of the trade (the tokens received) matches the protocol's expectations, preventing complex state manipulation attacks.


By forcing all interactions through these "Safe Tunnels," Gearbox ensures that the Credit Account's state remains predictable at all times.

### [hashtag](https://docs.gearbox.finance/about-gearbox/core-architecture/adapters-integrations\#the-router-intelligent-execution)    The Router: Intelligent Execution

While Adapters provide the _connection_, the **Router** provides the _path_.

DeFi strategies are rarely simple. A user might want to "Zap" from USDC directly into a Convex Curve-stETH position. This requires multiple steps:

1. Swap USDC -> WETH (Uniswap)

2. Deposit WETH -> stETH (Lido)

3. Deposit stETH + WETH -> steCRV (Curve)

4. Stake steCRV -> Convex


The Gearbox Router calculates the optimal path across all enabled Adapters and bundles these steps into a single **Multicall**.

![](https://docs.gearbox.finance/~gitbook/image?url=https%3A%2F%2F2617978714-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252FviVygst6ymEvrLTl74w1%252Fuploads%252FsufEtPhfvvtWxIBeRuX0%252Fimage.png%3Falt%3Dmedia%26token%3D748a167d-bf52-418b-9b31-269d890e0c3e&width=768&dpr=3&quality=100&sign=66d26f77&sv=2)

### [hashtag](https://docs.gearbox.finance/about-gearbox/core-architecture/adapters-integrations\#curator-responsibilities)    Curator Responsibilities

As a Curator, the choice of Adapters defines the **Utility** of the market.

1. **Enable Liquidity:** If a market accepts `wstETH` as collateral, the Curator should enable DEX Adapters (e.g., Uniswap or Curve) that support `wstETH` trading. Without it, users cannot swap into the Debt token. Limited allowed adapters will result in high slippage losses.

2. **Enable Yield:** To offer a "Farming Strategy," the Curator must enable the specific Adapter for that farm (e.g., the Convex Adapter or Midas vault adapter).

3. **Risk Management:** If a specific external protocol is hacked or becomes risky, the Curator can **Disable** that specific Adapter instantly via the Emergency Admin, protecting the pool from further exposure.


### [hashtag](https://docs.gearbox.finance/about-gearbox/core-architecture/adapters-integrations\#learn-more)    Learn More

- **Solvency checks:** How accounts are kept overcollateralized after each operation?



  - [Credit Suite (The Strategy Module)](https://docs.gearbox.finance/about-gearbox/core-architecture/credit-suite)


- **Unique usecases:** How Credit Accounts and adaptersunlock new credit interactions.



  - [Usecase: Direct Redemptions](https://docs.gearbox.finance/about-gearbox/reference/direct-redemptions)


[PreviousCredit Suite (The Strategy Module)chevron-left](https://docs.gearbox.finance/about-gearbox/core-architecture/credit-suite) [NextInterest Rate Modelchevron-right](https://docs.gearbox.finance/about-gearbox/economics-and-risk/interest-rate-model)

Last updated 2 months ago