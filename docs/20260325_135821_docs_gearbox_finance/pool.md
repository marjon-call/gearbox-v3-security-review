---
source: https://docs.gearbox.finance/about-gearbox/core-architecture/pool
crawled_at: 2026-03-25T13:58:21.082366
---

The **Liquidity Pool** serves as the liability side of the Gearbox Protocol balance sheet. It is a passive, ERC-4626 compliant smart contract where lenders deposit assets (e.g., USDC, WETH) to earn yield.

Unlike traditional lending protocols where a pool interacts directly with individual borrowers, the Gearbox Pool operates on a **Wholesale Banking Model**. It does not lend directly to users; instead, it allocates capital to **Credit Suites** (Credit Managers), which act as specialized lending branches with distinct risk configurations.

### [hashtag](https://docs.gearbox.finance/about-gearbox/core-architecture/pool\#core-mechanics)    Core Mechanics

#### [hashtag](https://docs.gearbox.finance/about-gearbox/core-architecture/pool\#id-1.-passive-liquidity-and-erc-4626)    1\. Passive Liquidity & ERC-4626

The Pool is strictly passive. It holds the underlying asset and issues **Diesel Tokens** (dTokens) to depositors as a receipt of liquidity provision.

- **Standard:** Fully compliant with [ERC-4626arrow-up-right](https://www.google.com/url?sa=E&q=https%3A%2F%2Feips.ethereum.org%2FEIPS%2Feip-4626) (Tokenized Vault Standard).

- **Fungibility:** Diesel Tokens are fungible and transferable, allowing them to be used as collateral in other DeFi protocols.

- **Liquidity:** Deposits and withdrawals are instant subject to available amount of unborrowed liquidity.


#### [hashtag](https://docs.gearbox.finance/about-gearbox/core-architecture/pool\#id-2.-diesel-tokens-non-rebasing-yield)    2\. Diesel Tokens (Non-Rebasing Yield)

Yield accrual in Gearbox is reflected through the **Exchange Rate**, not through balance updates.

- **Non-Rebasing:** Unlike aTokens (Aave), the wallet balance of Diesel Tokens does not increase over time.

- **Value Accrual:** As borrowers pay interest, the amount of underlying assets in the Pool grows while the supply of Diesel Tokens remains constant. Consequently, the exchange rate increases.
Borrow rates are determined using Utilization-based Interest Rate Model and collateral-specific rates.


ExchangeRate=TotalAssets(Principal+Interest)TotalSupplyofdTokens
Exchange\ Rate = \\frac{Total\ Assets\ (Principal + Interest)}{Total\ Supply\ of\ dTokens}
ExchangeRate=TotalSupplyofdTokensTotalAssets(Principal+Interest)​

#### [hashtag](https://docs.gearbox.finance/about-gearbox/core-architecture/pool\#id-3.-the-branch-model-wholesale-lending)    3\. The Branch Model (Wholesale Lending)

The Pool delegates the complexity of risk management and borrower interaction to **Credit Suites**.

- **The Pool (Wholesale Bank):** Aggregates liquidity from lenders. It has no knowledge of individual borrowers, collateral types, or liquidation logic. Its only function is to lend capital to approved Credit Suites up to a defined limit.

- **Credit Suites (Retail Branches):** Borrow liquidity from the Pool to fund Credit Accounts. Each Credit Suite enforces specific risk parameters (LTV, allowed assets, liquidation rules).


This separation of concerns ensures that the Pool remains lightweight and secure, while complexity is pushed to the periphery (the Suites).

### [hashtag](https://docs.gearbox.finance/about-gearbox/core-architecture/pool\#risk-isolation-and-allocation)    Risk Isolation & Allocation

A single Pool can fund multiple Credit Suites simultaneously. The Market Curator manages the Pool's risk exposure by setting a **Debt Ceiling** for each connected Credit Suite.

- **Allocation Limits:** The Curator defines the maximum capital available to each CreditSuite (e.g., 80% to a Low-Risk Product, 20% to a High-Risk Product).

- **Firewalling:** If a specific Strategy (Credit Suite) suffers a failure or bad debt, the loss is contained within that Creit Suite's allocation. The Pool's exposure is limited to the capital lent to that specific branch, protecting the remaining liquidity.


### [hashtag](https://docs.gearbox.finance/about-gearbox/core-architecture/pool\#automated-insurance-mechanism)    Automated Insurance mechanism

Gearbox V3 implements an automated **First-Loss Capital** buffer to protect Passive Lenders from bad debt. This mechanism prioritizes protocol solvency over profit distribution by strictly retaining revenue within the until specific safety targets are met.

### [hashtag](https://docs.gearbox.finance/about-gearbox/core-architecture/pool\#learn-more)    Learn More

- **Yield source:** How is the utilization-driven interest rate calculated?



  - [Interest Rate Model](https://docs.gearbox.finance/about-gearbox/economics-and-risk/interest-rate-model)


- **Yield optimization & risk control:** How are collateral-specific rates and collateral exposure limits handled?



  - [Collateral Limits & Specific rates](https://docs.gearbox.finance/about-gearbox/economics-and-risk/quota-controls)


- **Deposits utilization:** Where is the liquidity actually used or lent to?



  - [Credit Suite (The Strategy Module)](https://docs.gearbox.finance/about-gearbox/core-architecture/credit-suite)


- **Insurance from Bad debt:** Learn how the underlying mechanism works in detail.



  - [Insurance & Solvency Reserves](https://docs.gearbox.finance/about-gearbox/economics-and-risk/insurance-and-solvency-reserves)


[PreviousFor Asset Issuers & Protocolschevron-left](https://docs.gearbox.finance/about-gearbox/exploration-paths/for-asset-issuers-protocols) [NextCredit Suite (The Strategy Module)chevron-right](https://docs.gearbox.finance/about-gearbox/core-architecture/credit-suite)

Last updated 2 months ago