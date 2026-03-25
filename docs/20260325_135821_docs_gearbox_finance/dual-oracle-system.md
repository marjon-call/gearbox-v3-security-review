---
source: https://docs.gearbox.finance/about-gearbox/economics-and-risk/smart-oracles/dual-oracle-system
crawled_at: 2026-03-25T13:58:21.083742
---

The Dual-Oracle System is the primary defense layer against price manipulation and oracle failure. By decoupling the valuation source used for liquidations from the source used for user operations, Gearbox ensures that short-term volatility or manipulation in one feed cannot be exploited to drain protocol liquidity.

### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/smart-oracles/dual-oracle-system\#dual-feed-architecture)    Dual-Feed Architecture

Every asset in a Gearbox Market is configured with two independent price feeds. The protocol applies distinct logic to each feed depending on the context of the transaction.

#### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/smart-oracles/dual-oracle-system\#id-1.-main-feed-solvency-and-liquidation)    1\. Main Feed (Solvency & Liquidation)

The **Main Feed** serves as the authoritative source for the system's internal accounting.

- **Role:** Determines the Health Factor ($H\_f$) for liquidation triggers.

- **Objective:** To reflect the asset's valuation for long-term solvency.


#### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/smart-oracles/dual-oracle-system\#id-2.-reserve-feed-safety-and-operations)    2\. Reserve Feed (Safety & Operations)

The **Reserve Feed** acts as a sanity check for user-initiated actions.

- **Role:** Validates solvency during collateral withdrawals, debt increases, or complex multicall executions.

- **Objective:** To prevent users from exploiting temporary price divergences to withdraw more collateral than they are entitled to.


### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/smart-oracles/dual-oracle-system\#pricing-methodologies)    Pricing Methodologies

To understand the utility of the Dual-Oracle system, one must first distinguish between the two primary methodologies for pricing DeFi assets.

#### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/smart-oracles/dual-oracle-system\#id-1.-fundamental-price-hardcoded-backing-value)    1\. Fundamental Price (Hardcoded / Backing Value)

Prices the token based on the reserves that back it or its exchange rate (e.g., `1 stETH = 1 ETH` or `1 Stablecoin = $1`).

Stakeholder

Pros

Cons

**Borrowers**

**Stability:** Minimal risk of liquidation due to temporary market de-pegs.
**Accuracy:** Reflects true staking appreciation immediately.

—

**Lenders**

**Manipulation Resistance:** Immune to low-liquidity DEX manipulation.

**Insolvency Risk:** May overprice assets during real backing failures.
**Liquidity Lock:** Funds may become stuck if the market price drops below the fundamental price, removing incentives for repayment.

#### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/smart-oracles/dual-oracle-system\#id-2.-secondary-market-price)    2\. Secondary Market Price

Prices the token based on buy/sell activity on DEXes or CEXes.

Stakeholder

Pros

Cons

**Borrowers**

—

**Capital Inefficiency:** Must maintain higher Health Factors to buffer against volatility.
**Liquidation Risk:** Susceptible to cascading liquidations during market panic.

**Lenders**

**Pessimistic Pricing:** Liquid tokens usually trade at a discount to backing, providing a safety buffer.
**Reactivity:** Fast reaction to real market drops.

**Manipulation Risk:** Illiquid markets can be pumped to drain pool reserves at inflated valuations.
**Bad Debt:** Liquidation cascades can lead to overselling collateral below debt value.

### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/smart-oracles/dual-oracle-system\#comparison-logic-the-safe-price)    Comparison Logic: The "Safe Price"

When a Credit Account executes a transaction that reduces its collateralization (e.g., withdrawing funds or borrowing more), the protocol calculates the account's value using the **Safe Price**.

The Safe Price is derived dynamically for every asset in the portfolio:

PSafe=min⁡(PMain,PReserve)P\_{Safe} = \\min(P\_{Main}, P\_{Reserve})PSafe​=min(PMain​,PReserve​)

This `min()` logic creates an automatic circuit breaker. If the Main Feed and Reserve Feed diverge, the protocol enforces the lower (more pessimistic) valuation for all user operations, preventing the extraction of value during de-pegs or manipulation events.

### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/smart-oracles/dual-oracle-system\#scenario-analysis-the-best-of-both-worlds)    Scenario Analysis: The "Best of Both Worlds"

By configuring the **Main Feed** as a Fundamental source and the **Reserve Feed** as a Market source, Gearbox protects lenders from manipulation while preserving capital efficiency for borrowers.

The table below illustrates a scenario where a collateral token (e.g., sUSDe or deUSD) is used to borrow a stablecoin (USDC).

Scenario

Dual-Oracle System

Hardcoded Feed Only

Market Feed Only

**Market price drops > 2.5%** _(Normal Volatility)_

✅ **No Liquidations**
Main feed remains stable.

✅ **No Liquidations**

⚠️ **Liquidations Triggered**
Risky positions are closed due to volatility.

**Market price drops > 10%** _(De-peg / Panic)_

⚠️ **No Liquidations**

✅ **Withdrawals Blocked**
Safe Price uses the lower Market price ($0.90). Users cannot withdraw the "overvalued" asset, trapping liquidity in the protocol until solvency is resolved.

⚠️ **No Liquidations**

🚨 **Attack Vector:**
Attacker buys asset at $0.90, borrows $0.915 against it (at Face Value).
**Result:** Protocol drained; Bad Debt created.

🚨 **Mass Liquidations**
Major portion of positions liquidated, potentially crashing price further.

**Market price pumps > 2.5%** _(Normal Volatility)_

✅ **No Liquidations**

✅ **No Liquidations**

✅ **No Liquidations**

**Market price pumps > 10%** _(Illiquid Market Manipulation)_

✅ **No Liquidations**

✅ **Borrowing Blocked**
Safe Price uses the lower Fundamental price ($1.00). User cannot borrow against the inflated Market price ($1.10).

✅ **No Liquidations**

✅ **No Liquidations**

🚨 **Attack Vector:**
Attacker mints asset at $1.00, pumps market to $1.10, borrows $1.02.
**Result:** Protocol drained due to inflated valuation.

### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/smart-oracles/dual-oracle-system\#circuit-breakers-and-interaction-blocking)    Circuit Breakers & Interaction Blocking

The Dual-Oracle system enforces logic that effectively forbids interactions when data integrity is compromised.

#### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/smart-oracles/dual-oracle-system\#transaction-level-blocking)    Transaction-Level Blocking

The system does not require a global pause to stop exploits. It blocks individual transactions based on real-time data divergence:

- **Withdrawal Block:** If $P\_{Main} \\gg P\_{Reserve}$, the user's borrowing power is constrained by $P\_{Reserve}$. Users cannot withdraw funds based on the inflated Main price.

- **Liquidation Protection:** Liquidations rely solely on the **Main Feed**. If the Main Feed is accurate but the Reserve Feed is broken/manipulated, liquidations can still proceed to keep the pool solvent, while user withdrawals (which require Reserve validation) are temporarily blocked to prevent capital flight.


#### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/smart-oracles/dual-oracle-system\#divergence-thresholds)    Divergence Thresholds

While the protocol uses the `min()` logic continuously, significant divergence between Main and Reserve feeds serves as an off-chain signal for Risk Curators.

- **Soft Breaker:** Small deviations are absorbed by the `min()` logic, simply reducing capital efficiency slightly.

- **Hard Breaker:** Large deviations typically indicate a de-peg or oracle failure. In these scenarios, the `min()` logic effectively freezes new borrowing and withdrawals for that specific asset until the feeds converge or the Instance Owner updates the configuration.


* * *

#### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/smart-oracles/dual-oracle-system\#learn-more)    Learn More

- **Bad debt handling:** How does the protocol handle bad debt if price safety mechanisms fail?



  - [Loss Policy](https://docs.gearbox.finance/about-gearbox/economics-and-risk/smart-oracles/loss-policy)


- **Price feed sources:** Where do the raw Main and Reserve price feeds originate?



  - [Smart Oracles](https://docs.gearbox.finance/about-gearbox/economics-and-risk/smart-oracles)


[PreviousSmart Oracleschevron-left](https://docs.gearbox.finance/about-gearbox/economics-and-risk/smart-oracles) [NextLoss Policychevron-right](https://docs.gearbox.finance/about-gearbox/economics-and-risk/smart-oracles/loss-policy)

Last updated 2 months ago