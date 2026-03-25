---
source: https://docs.gearbox.finance/about-gearbox/economics-and-risk/interest-rate-model
crawled_at: 2026-03-25T13:58:21.082809
---

The Interest Rate Model (IRM) functions as the protocol's algorithmic central bank. Its primary objective is to balance **capital efficiency** (maximizing yield for lenders) with **liquidity availability** (ensuring lenders can withdraw assets).

It achieves this by dynamically adjusting the Base Borrow Rate based on the **Utilization Rate** of the Liquidity Pool.

### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/interest-rate-model\#the-utilization-curve)    The Utilization Curve

The cost of borrowing is a function of demand. As the pool becomes more utilized (more funds borrowed), the interest rate rises to incentivize repayments and attract new deposits.

Gearbox employs a **Two-Kink Piecewise Linear Model**. This design creates a specific "Optimal Zone" where rates remain stable, preventing volatility during normal market activity while aggressively penalizing over-utilization.

#### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/interest-rate-model\#mathematical-structure)    Mathematical Structure

The curve is defined by two utilization thresholds (Kinks), denoted as U\_1 and U\_2, creating three distinct slope zones:

1. **Growth Zone (0% to U\_1):**



   - **Behavior:** Rates increase slowly.

   - **Intent:** Incentivize early borrowing and ramp up utilization to efficient levels.


2. **Optimal Zone (U\_1 to U\_2):**



   - **Behavior:** Rates remain relatively stable or rise moderately.

   - **Intent:** Create a predictable cost of capital for borrowers while ensuring sufficient yield for lenders. This is the target operating range of the pool.


3. **Liquidity Crunch Zone (> U\_2):**



   - **Behavior:** Rates spike exponentially (High Slope).

   - **Intent:** Force immediate deleveraging. When utilization breaches U\_2, the cost of capital exceeds market returns, compelling borrowers to close positions and restoring liquidity for lender withdrawals.


#### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/interest-rate-model\#formula)    Formula

The Borrow Rate R(U) is calculated as:

R(U)={Rbase+UU1Rslope1,U≤U1Rbase+Rslope1+U−U1U2−U1Rslope2,U1<U≤U2Rbase+Rslope1+Rslope2+U−U21−U2Rslope3,U>U2
R(U)=
\\begin{cases}
R\_{\\text{base}} + \\dfrac{U}{U\_1} R\_{\\text{slope1}},
& U \\le U\_1 \\\\[6pt\]

R\_{\\text{base}} + R\_{\\text{slope1}}
\+ \\dfrac{U - U\_1}{U\_2 - U\_1} R\_{\\text{slope2}},
& U\_1 < U \\le U\_2 \\\\[6pt\]

R\_{\\text{base}} + R\_{\\text{slope1}} + R\_{\\text{slope2}}
\+ \\dfrac{U - U\_2}{1 - U\_2} R\_{\\text{slope3}},
& U > U\_2
\\end{cases}R(U)=⎩⎨⎧​Rbase​+U1​U​Rslope1​,Rbase​+Rslope1​+U2​−U1​U−U1​​Rslope2​,Rbase​+Rslope1​+Rslope2​+1−U2​U−U2​​Rslope3​,​U≤U1​U1​<U≤U2​U>U2​​

Where:

- U: Current Utilization Rate (Total Debt / Total Assets).

- R\_base: The minimum starting rate (y-intercept).

- R\_slope: The rate of change in each zone.


_**Reference:**_

- [Desmos IRM visualizerarrow-up-right](https://www.desmos.com/calculator/d281eeb4a9)


### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/interest-rate-model\#liquidity-reservation)    Liquidity Reservation

A critical feature of the Gearbox IRM is the enforcement of **Exit Liquidity**.

In standard lending protocols, 100% utilization means lenders cannot withdraw their funds until a borrower repays. Gearbox mitigates this risk through **Liquidity Reservation**.

#### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/interest-rate-model\#the-reservation-cap)    The Reservation Cap

Curators can configure the market to strictly forbid new borrowing once utilization reaches U\_2.

- **Mechanism:** If `isBorrowingMoreU2Forbidden` is enabled, any transaction attempting to increase debt beyond the U\_2 threshold will revert.

- **Result:** The remaining liquidity (from U\_2 to 100%) is effectively reserved for lender withdrawals. Even in periods of peak demand, a buffer of liquid assets remains available in the pool.


### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/interest-rate-model\#total-cost-of-capital)    Total Cost of Capital

The Interest Rate Model determines the **Base Rate** of the pool. The final cost to a borrower includes additional collateral-specific rate.

#### [hashtag](https://docs.gearbox.finance/about-gearbox/economics-and-risk/interest-rate-model\#learn-more)    Learn More

- **Asset-specific risk premiums:** Borrowers holding specific collateral assets may incur an additional Quota Rate on top of the base rate.



  - [Collateral Limits & Specific rates](https://docs.gearbox.finance/about-gearbox/economics-and-risk/quota-controls)


- **Protocol fees:** A portion of the interest paid is captured as revenue for the Protocol DAO and the Market Curator.



  - [DAO & Curators' business model](https://docs.gearbox.finance/about-gearbox/economics-and-risk/dao-and-curators-business-model)


[PreviousAdapters & Integrationschevron-left](https://docs.gearbox.finance/about-gearbox/core-architecture/adapters-integrations) [NextCollateral Limits & Specific rateschevron-right](https://docs.gearbox.finance/about-gearbox/economics-and-risk/quota-controls)

Last updated 2 months ago