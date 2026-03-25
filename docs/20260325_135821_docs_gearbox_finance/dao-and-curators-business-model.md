---
source: https://docs.gearbox.finance/about-gearbox/economics-and-risk/dao-and-curators-business-model
crawled_at: 2026-03-25T13:58:21.083954
---

### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/dao-and-curators-business-model\#interest-fee-revenue-from-borrowing)    Interest Fee (Revenue from Borrowing)

The **Interest Fee** is the primary revenue source for the protocol and curators. It is a percentage markup applied to the borrowing interest paid by users.

#### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/dao-and-curators-business-model\#how-it-works)    How It Works

Unlike some protocols where the protocol fee is subtracted from the yield paid to liquidity providers (a “rake”), Gearbox uses an **additive model**. The fee is added on top of the base interest rate.

- **Base & Collateral-specific Rate**
The rate determined by the Interest Rate Model (IRM) plus any collateral-specific adjustments.
_This portion is paid entirely to Liquidity Providers._

- **Interest Fee**
A percentage markup applied to the Base Rate.
_This portion is paid to the Market Curator and the Gearbox DAO._


#### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/dao-and-curators-business-model\#borrower-rate-formula)    Borrower Rate Formula

RateBorrower=(RateBase+RateCollateral−specific)×(1+FeeInterest)
Rate\_{Borrower} = (Rate\_{Base} + Rate\_{Collateral-specific}) \\times (1 + Fee\_{Interest})RateBorrower​=(RateBase​+RateCollateral−specific​)×(1+FeeInterest​)

#### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/dao-and-curators-business-model\#example-calculation)    Example Calculation

If market conditions dictate a base rate of **5%**, and the Curator has configured an Interest Fee of **20%**:

1. **Liquidity Providers earn:** 5.00%

2. **Protocol markup:** 5.00% x 20% = 1.00%

3. **Borrower pays:** 6.00%


* * *

### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/dao-and-curators-business-model\#revenue-split)    Revenue Split

By default, all collected Interest Fees are split:

- **50%** → Market Curator

- **50%** → Gearbox DAO


* * *

* * *

### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/dao-and-curators-business-model\#liquidation-economics-revenue-from-risk)    Liquidation Economics (Revenue from Risk)

When a Credit Account becomes insolvent, it is liquidated. During liquidation, penalties are applied to the borrower for two purposes:

- Incentivizing liquidators

- Generating protocol revenue


#### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/dao-and-curators-business-model\#components)    Components

Component

Recipient

Purpose

**Liquidation Premium**

Liquidator

Incentive (“bounty”) for executing the liquidation

**Liquidation Fee**

DAO & Curator

Protocol revenue from the liquidation

[PreviousLoss Policychevron-left](https://docs.gearbox.finance/about-gearbox/economics-and-risk/smart-oracles/loss-policy) [NextInsurance & Solvency Reserveschevron-right](https://docs.gearbox.finance/about-gearbox/economics-and-risk/insurance-and-solvency-reserves)

Last updated 2 months ago