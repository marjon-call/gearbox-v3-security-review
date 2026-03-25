---
source: https://docs.gearbox.finance/curator-docs/curation-step-by-step/allow-leverage-strategies
crawled_at: 2026-03-25T13:58:21.089611
---

## [hashtag](https://docs.gearbox.finance/curator-docs/curation-step-by-step/allow-leverage-strategies\#what-is-a-strategy)    What is a strategy?

A **Strategy** (technically a "Credit Manager") is a specific credit product offered to borrowers.

While the Pool holds the liquidity, the Strategy defines **how that liquidity can be used**.

- _Example 1:_ "Stablecoin Farming" (Low Risk, High LTV, Whitelisted Stablecoins only).

- _Example 2:_ "Memecoin Trading" (High Risk, Low LTV, Wide asset list).


You can attach multiple Strategies to a single Pool, allowing to segment risk and offer different terms for different user behaviors.

## [hashtag](https://docs.gearbox.finance/curator-docs/curation-step-by-step/allow-leverage-strategies\#prerequisites-the-strategy-library)    Prerequisites: The Strategy Library

To make setup easy, Gearbox uses **Strategy Bundles**. These are pre-configured "recipes" organized by the **Collateral Token** you want to support.

**How to check availability:**

1. Open the **New Strategy** tab in the interface.

2. **Search for the Target Token** you want users to leverage (e.g., search for `wstETH` or `sUSDe`).

3. **If the token appears:** A Strategy Bundle exists. Selecting it will automatically configure the necessary smart contract connections (Adapters) to enable leverage for that asset.

4. **If the token is missing:** A bundle for this specific asset hasn't been created yet.



   - _Action:_ Contact Gearbox Contributors to request a new Strategy Bundle.


### [hashtag](https://docs.gearbox.finance/curator-docs/curation-step-by-step/allow-leverage-strategies\#how-to-add-and-configure-a-strategy)    How to add and configure a strategy

1

## [hashtag](https://docs.gearbox.finance/curator-docs/curation-step-by-step/allow-leverage-strategies\#click-on-a-new-strategy-tab)    Click on a "New Strategy" tab

![](https://docs.gearbox.finance/~gitbook/image?url=https%3A%2F%2F494588385-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252F9n0QLqkiJru3BYkpyr8F%252Fuploads%252FU34xp9NLAHRxSViMvI5m%252FScreenshot%25202025-09-26%2520at%252018.13.37.png%3Falt%3Dmedia%26token%3D902e7398-1899-4c44-a769-7740e70c708b&width=768&dpr=3&quality=100&sign=fa3dac21&sv=2)

2

## [hashtag](https://docs.gearbox.finance/curator-docs/curation-step-by-step/allow-leverage-strategies\#select-strategy)    Select Strategy

Search for your Target Token to allow leverage on.

- _Note:_ The bundle automatically handles the complex technical setup (Adapter configuration), so you only need to focus on the financial parameters.


![](https://docs.gearbox.finance/~gitbook/image?url=https%3A%2F%2F494588385-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252F9n0QLqkiJru3BYkpyr8F%252Fuploads%252FVle2hZhJgAAyjE0azRXq%252Fimage.png%3Falt%3Dmedia%26token%3Dd011819f-f452-43f0-888c-326d6a3f67a6&width=768&dpr=3&quality=100&sign=33d3c233&sv=2)

**Liquidation Threshold (LT)**
This determines the maximum leverage.

- _Formula:_`Max Leverage = 1 / (1 - LT)`

- _Example:_ LT 90% = 10x Leverage. LT 80% = 5x Leverage.


**Interest Fee (Revenue)**
The percentage of the borrowing interest that is captured as revenue.

- _Split:_ By default, this fee is split 50/50 between Curator and the Gearbox DAO.

- _Impact:_ This is charged **on top** of the base rate. If the base rate is 5% and your fee is 20%, the borrower pays 6%.


circle-exclamation

**Important:** In the current version, the Interest Fee percentage is fixed upon deployment. To change it later, you must deploy a new Credit Manager.

circle-info

**Growth Hack:** Set a **0% Interest Fee** initially to attract early users with cheaper rates, then launch a new "Premium" strategy later once you have traction.

3

## [hashtag](https://docs.gearbox.finance/curator-docs/curation-step-by-step/allow-leverage-strategies\#liquidation-economics)    Liquidation Economics

These parameters ensure the system remains solvent by incentivizing third-party liquidators.

**Liquidation Premium (The Bounty)**
The percentage of collateral given to the liquidator as a reward.

**Liquidation Fee (The Penalty)**
The percentage of collateral taken by the Protocol (You + DAO) during a liquidation.

circle-info

**Risk Management Intuition:**
The Liquidation Premium is not just a "fee", it is the **incentive** for liquidators to keep the protocol solvent by forcefully exchanging Collateral token for the Debt token.
For the liquidations to happen organically, it must take multiple factors into account:

1. **Slippage:** The cost of selling the collateral on a DEX.

2. **Gas Costs:** The transaction fee to execute the liquidation.

3. **Time value of money + collateral risk:** If the asset is illiquid and/or has timelocked redemptions, liquidator will have to hold the collateral through redemption cycle.

4. **Oracle reliability:** Lending market values collateral by the oracle price, however "true" value at every given moment can differ with magnitude defined by oracle methodology and market conditions.


4

## [hashtag](https://docs.gearbox.finance/curator-docs/curation-step-by-step/allow-leverage-strategies\#position-limits)    Position Limits

**Min & Max Debt**
Defines the size of accounts allowed in this strategy.

- _Min Debt:_ Must be high enough to cover gas costs for liquidators. (e.g., $10,000+ on Ethereum Mainnet).

- _Max Debt:_ Limits exposure to a single whale.


**Max Enabled Tokens**
The maximum number of different tokens a user can hold as collateral simultaneously.

- _Rule of Thumb:_ Keep this number low (1) for efficiency. In practice, users rarely use more than 1 unique collateral token.


circle-exclamation

**Technical Constraint:**
The protocol enforces a ratio between your debt limits and the token count to ensure liquidations are always mathematically possible.

**Formula:**`maxDebt / minDebt <= 100 / maxEnabledTokens`

_Example:_ If you allow **4 tokens**, the ratio `100/4 = 25`. Therefore, your Max Debt cannot be more than **25x** your Min Debt.
_(If Min Debt = 10k, Max Debt must be <= 250k)._

5

## [hashtag](https://docs.gearbox.finance/curator-docs/curation-step-by-step/allow-leverage-strategies\#lifecycle-optional)    Lifecycle (Optional)

If you are running a fixed-term lending product (e.g., a "Season 1" pool or a bond-like structure), you can configure expiration settings.

**Expiration Date**
The timestamp after which the strategy winds down.

- _Behavior:_ After this date, **all** accounts can be liquidated, regardless of their Health Factor. Borrowing is disabled.


**Expired Premium & Fee**
You can set different liquidation penalties that apply _only_ after the expiration date.

- _Use Case:_ Usually set lower than standard penalties to minimize users' losses if market conditions allow it.


6

#### [hashtag](https://docs.gearbox.finance/curator-docs/curation-step-by-step/allow-leverage-strategies\#review-and-deploy)    Review & Deploy

Review the configuration summary.

![](https://docs.gearbox.finance/~gitbook/image?url=https%3A%2F%2F494588385-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252F9n0QLqkiJru3BYkpyr8F%252Fuploads%252F01qxNt1tNBoxBAk4ofeV%252Fimage.png%3Falt%3Dmedia%26token%3D7b75c60c-7ec0-42da-8265-465290f6d518&width=768&dpr=3&quality=100&sign=8d915983&sv=2)

### [hashtag](https://docs.gearbox.finance/curator-docs/curation-step-by-step/allow-leverage-strategies\#next-steps)    Next Steps

Now you need to ensure that the resulting market state matches with the expectations. The best way to do it is to simulate execution of the real transactions on chain fork.

The Testing section will show how to do it.

[PreviousCreate a Marketchevron-left](https://docs.gearbox.finance/curator-docs/curation-step-by-step/create-a-market) [NextVerify & Simulatechevron-right](https://docs.gearbox.finance/curator-docs/curation-step-by-step/test-transaction-on-chain-fork)

Last updated 2 months ago