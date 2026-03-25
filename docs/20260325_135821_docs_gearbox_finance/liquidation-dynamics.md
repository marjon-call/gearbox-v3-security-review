---
source: https://docs.gearbox.finance/about-gearbox/economics-and-risk/liquidation-dynamics
crawled_at: 2026-03-25T13:58:21.083174
---

The solvency of a Credit Account is determined deterministically on-chain. If an account's risk-adjusted value falls below its liabilities, the protocol enforces liquidation to protect liquidity providers.

### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/liquidation-dynamics\#solvency-definition-the-health-factor)    Solvency Definition: The Health Factor

The core metric for solvency is the **Health Factor (HF)**.

HF=TWVTotalDebtHF = \\frac{TWV}{Total Debt}HF=TotalDebtTWV​

Where:

- **TWV (Total Weighted Value):** The risk-adjusted, quota-limited value of the collateral assets, measured in the underlying token.

- **Total Debt:** The total amount of underlying token owed, including principal, accrued interest, and quota interest.


#### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/liquidation-dynamics\#total-weighted-value-twv)    Total Weighted Value (TWV)

TWV represents the maximum debt the current collateral portfolio can support. Unlike standard Net Asset Value, Gearbox discounts collateral based on its **Liquidation Threshold (LT)** and caps it by the **Quota** allocated to that asset.

TWV=∑iMaxEnabledTokensmin⁡(Quotai,Balancei×Pricei×LTi)PriceunderlyingTWV = \\frac{\\sum\_{i}^{MaxEnabledTokens}{\\min{(Quota\_i, Balance\_i \\times Price\_i \\times LT\_i)}}}{Price\_{underlying}}TWV=Priceunderlying​∑iMaxEnabledTokens​min(Quotai​,Balancei​×Pricei​×LTi​)​

- **Quota\_i**: The specific portion of the account's debt limit allocated to token i.

- **Balance\_i**: The balance of token i in the Credit Account.

- **Price\_i**: The current oracle price of token i.

- **LT\_i**: The Liquidation Threshold for token i.

- **Price\_{underlying}**: The current oracle price of the underlying borrowed asset.


> **Note:** The `min` function ensures that a specific collateral asset cannot secure more debt than its allocated Quota allows, regardless of its market value.

#### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/liquidation-dynamics\#liquidation-condition)    Liquidation Condition

An account is liquidatable if:

1. **HF < 1**: The TWV is less than the Total Debt.

2. **Expiration**: The Credit Manager has reached its maturity date (for fixed-term strategies).


### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/liquidation-dynamics\#partial-liquidation-deleverage)    Partial Liquidation (Deleverage)

To prevent total loss of user positions during minor market dips, the protocol supports **Partial Liquidation**. This mechanism sells only enough collateral to restore the Health Factor to a safe level, rather than closing the entire position.

This process is typically executed by a specialized Deleverage Bot.

#### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/liquidation-dynamics\#execution-logic)    Execution Logic

When HF drops below a configured `minHF` (but is typically still > 1), the bot executes a deleveraging transaction:

1. Calculates the amount of collateral required to be sold to raise HF to `targetHF`.

2. Repays a portion of the debt.

3. Charges a reduced premium compared to full liquidation.


#### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/liquidation-dynamics\#configuration-parameters)    Configuration Parameters

Parameter

Description

**minHF**

The threshold triggering partial liquidation (e.g., 1.05).

**maxHF**

The target Health Factor after deleveraging.

**PremiumScale**

The percentage of the full Liquidation Premium charged (e.g., 50% of standard premium).

### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/liquidation-dynamics\#full-liquidation)    Full Liquidation

If Partial Liquidation is insufficient or if HF drops significantly below 1, a **Full Liquidation** occurs. The liquidator repays the total debt and claims the collateral assets at a discount.

#### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/liquidation-dynamics\#total-value-calculation)    Total Value Calculation

Liquidation math relies on the **Total Value** of the account (undiscounted NAV), measured in the underlying token.

TotalValue=∑iMaxEnabledTokensBalancei×PriceiPriceunderlyingTotal Value = \\frac{\\sum\_{i}^{MaxEnabledTokens}{Balance\_i \\times Price\_i}}{Price\_{underlying}}TotalValue=Priceunderlying​∑iMaxEnabledTokens​Balancei​×Pricei​​

#### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/liquidation-dynamics\#liquidator-incentive)    Liquidator Incentive

The liquidator receives the collateral assets valued at a discount (the Liquidation Premium).

LiquidatorProfit=TotalValue×LiquidationPremium−GasCostLiquidatorProfit = TotalValue \\times LiquidationPremium - GasCostLiquidatorProfit=TotalValue×LiquidationPremium−GasCost

#### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/liquidation-dynamics\#borrower-loss)    Borrower Loss

The borrower loses the collateral used to pay the debt, the premium, and the protocol fee.

AccountLoss=min⁡(TotalValue×(LiquidationPremium+LiquidationFee),TotalValue−TotalDebt)AccountLoss = \\min(TotalValue \\times (LiquidationPremium + LiquidationFee), TotalValue - Total Debt)AccountLoss=min(TotalValue×(LiquidationPremium+LiquidationFee),TotalValue−TotalDebt)

- **Liquidation Premium:** Paid to the liquidator.

- **Liquidation Fee:** Paid to the Protocol (Curator & DAO).


### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/liquidation-dynamics\#bad-debt-and-socialization)    Bad Debt & Socialization

**Bad Debt** occurs when a Credit Account is liquidated while its **Total Value** is less than its **Total Debt**.

#### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/liquidation-dynamics\#resolution-mechanism)    Resolution Mechanism

1. **Fee Buffer:** Unclaimed protocol fees (Curator/DAO share) are burned to cover the deficit.

2. **Socialization:** If fees are insufficient, the remaining loss is socialized among Liquidity Providers by reducing the exchange rate of the Diesel Token (LP token).


#### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/liquidation-dynamics\#learn-more)    Learn More

- **Data sources:** How does the protocol obtain asset prices for Total Weighted Value (TWV) calculations?



  - [Price Oracle](https://docs.gearbox.finance/about-gearbox/economics-and-risk/price-oracle)


- **Parameter control:** Who sets liquidation thresholds (LT), premiums, and fees?



  - [Risk Configuration Dictionary](https://docs.gearbox.finance/about-gearbox/reference/risk-configuration-dictionary)


- **Quota mechanics:** How are quota limits defined and adjusted?



  - [Collateral Limits & Specific rates](https://docs.gearbox.finance/about-gearbox/economics-and-risk/quota-controls)


[PreviousCollateral Limits & Specific rateschevron-left](https://docs.gearbox.finance/about-gearbox/economics-and-risk/quota-controls) [NextDeleverage botchevron-right](https://docs.gearbox.finance/about-gearbox/economics-and-risk/liquidation-dynamics/deleverage-bot)

Last updated 2 months ago