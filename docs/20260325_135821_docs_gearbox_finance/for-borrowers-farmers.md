---
source: https://docs.gearbox.finance/about-gearbox/exploration-paths/for-borrowers-farmers
crawled_at: 2026-03-25T13:58:21.081929
---

#### [hashtag](https://docs.gearbox.finance/about-gearbox/exploration-paths/for-borrowers-farmers\#phase-1-feasibility-and-capacity-analysis)    Phase 1: Feasibility & Capacity Analysis

**User Intent:** Determine if the protocol can support the target strategy size and complexity.

Key Question

System Answer

Sitemap Component

**"What constrains position size?"**

**Liquidity & Exposure Limits.** Capacity is bounded by two distinct factors: 1) Global liquidity availability in the Pool, and 2) Strategy-specific Debt Ceilings defined by the Curator.

[poolarrow-up-right](https://gearbox.gitbook.io/gearbox-docs/about-gearbox/core-architecture/pool) <br> [risk-configuration-dictionaryarrow-up-right](https://gearbox.gitbook.io/gearbox-docs/about-gearbox/reference/risk-configuration-dictionary)

**"What are the primary risk vectors?"**

**Risk Vector Identification.** Borrowers face three primary threats: 1) **Market Risk** (Collateral volatility), 2) **Rate Risk** (Utilization-driven cost spikes), and 3) **Liquidity Risk** (Inability to exit via external DEX liquidity).

[liquidation-dynamicsarrow-up-right](https://gearbox.gitbook.io/gearbox-docs/about-gearbox/economics-and-risk/liquidation-dynamics)

**"Is the target collateral eligible?"**

**Collateral Allowlist.** Each Credit Manager enforces a strict allowlist of assets. Tokens not explicitly whitelisted cannot be held within the Credit Account.

[credit-suitearrow-up-right](https://gearbox.gitbook.io/gearbox-docs/about-gearbox/core-architecture/credit-suite)

#### [hashtag](https://docs.gearbox.finance/about-gearbox/exploration-paths/for-borrowers-farmers\#phase-2-cost-of-carry-modeling)    Phase 2: Cost of Carry Modeling

**User Intent:** Model the dynamic cost of capital to project net yield and volatility exposure.

Key Question

System Answer

Sitemap Component

**"What drives the base rate?"**

**Interest Rate Model.** Rates are dynamic and determined by **Pool Utilization**. Large withdrawals by LPs can cause immediate utilization spikes, increasing the cost of capital.

[interest-rate-modelarrow-up-right](https://gearbox.gitbook.io/gearbox-docs/about-gearbox/economics-and-risk/interest-rate-model)

**"Are there asset-specific premiums?"**

**Quota Rates.** Illiquid or high-volatility collateral assets may carry an _additional_ interest premium (Quota Rate) imposed by the Quota Keeper, independent of the base pool rate.

[quota-controlsarrow-up-right](https://gearbox.gitbook.io/gearbox-docs/about-gearbox/economics-and-risk/quota-controls)

**"What is the protocol take rate?"**

**Interest Fee.** The Curator and DAO capture a fixed percentage of the interest paid. This markup is additive to the base rate paid to LPs.

[risk-configuration-dictionaryarrow-up-right](https://gearbox.gitbook.io/gearbox-docs/about-gearbox/reference/risk-configuration-dictionary)

#### [hashtag](https://docs.gearbox.finance/about-gearbox/exploration-paths/for-borrowers-farmers\#phase-3-solvency-and-liquidation-mechanics)    Phase 3: Solvency & Liquidation Mechanics

**User Intent:** Define the liquidation boundary and the economic consequences of insolvency.

Key Question

System Answer

Sitemap Component

**"What triggers liquidation?"**

**Liquidation Triggers.** Insolvency can result from: 1) Collateral depreciation, 2) Debt asset appreciation, or 3) **Accrued Interest** (Rate spikes eroding the Health Factor).

[liquidation-dynamicsarrow-up-right](https://gearbox.gitbook.io/gearbox-docs/about-gearbox/economics-and-risk/liquidation-dynamics)

**"What is the penalty structure?"**

**Liquidation Premium.** Upon liquidation, the borrower forfeits a fixed percentage (e.g., 5%) of the liquidated collateral to the third-party liquidator.

[liquidation-dynamicsarrow-up-right](https://gearbox.gitbook.io/gearbox-docs/about-gearbox/economics-and-risk/liquidation-dynamics)

**"Are automated mitigations available?"**

**Partial Liquidation & Deleverage.** The protocol supports partial liquidations to restore solvency without full closure. Automated deleveraging tools can be utilized to maintain the Health Factor.

[liquidation-dynamicsarrow-up-right](https://gearbox.gitbook.io/gearbox-docs/about-gearbox/economics-and-risk/liquidation-dynamics)

#### [hashtag](https://docs.gearbox.finance/about-gearbox/exploration-paths/for-borrowers-farmers\#phase-4-governance-and-parameter-risk)    Phase 4: Governance & Parameter Risk

**User Intent:** Assess the risk of adverse parameter changes by the market operator.

Key Question

System Answer

Sitemap Component

**"Can parameters change mid-trade?"**

**Parameter Risk.** Yes. Curators can modify Liquidation Thresholds (LTVs). However, these changes are subject to a mandatory **Timelock**, providing a window for borrowers to adjust or exit.

[risk-configuration-dictionaryarrow-up-right](https://gearbox.gitbook.io/gearbox-docs/about-gearbox/reference/risk-configuration-dictionary)

**"What are the operational circuit breakers?"**

**Smart Oracles & Pauses.** 1) Significant deviation between Main and Reserve price feeds will block operations. 2) Admins retain the ability to pause Credit Managers in emergency scenarios.

[smart-oraclesarrow-up-right](https://gearbox.gitbook.io/gearbox-docs/about-gearbox/economics-and-risk/smart-oracles)

**"Can access be revoked?"**

**Access Control.** Curators can forbid specific tokens or adapters, preventing borrowers from increasing exposure to those assets.

[market-curatorsarrow-up-right](https://gearbox.gitbook.io/gearbox-docs/about-gearbox/governance-and-operations/market-curators)

#### [hashtag](https://docs.gearbox.finance/about-gearbox/exploration-paths/for-borrowers-farmers\#phase-5-position-unwind-and-liquidity-dependencies)    Phase 5: Position Unwind & Liquidity Dependencies

**User Intent:** Evaluate the reliability of exit mechanisms under stress.

Key Question

System Answer

Sitemap Component

**"What are the execution dependencies?"**

**External Liquidity.** The "Atomic Close" relies on external DEX liquidity (e.g., Curve/Uniswap) to swap collateral for the debt asset. Thin liquidity or high slippage can cause repayment transactions to revert.

[adapters-integrationsarrow-up-right](https://gearbox.gitbook.io/gearbox-docs/about-gearbox/core-architecture/adapters-integrations)

**"What is the contingency procedure?"**

**Manual Unwind.** If atomic execution fails, the borrower must manually withdraw collateral (subject to solvency checks), execute swaps externally, and repay the debt.

[credit-suitearrow-up-right](https://gearbox.gitbook.io/gearbox-docs/about-gearbox/core-architecture/credit-suite)

</file>

[PreviousFor Lenders & LPschevron-left](https://docs.gearbox.finance/about-gearbox/exploration-paths/for-lenders-lps) [NextFor Market Curatorschevron-right](https://docs.gearbox.finance/about-gearbox/exploration-paths/for-curators)

Last updated 2 months ago