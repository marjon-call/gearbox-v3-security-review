---
source: https://docs.gearbox.finance/curator-docs/introduction/the-market
crawled_at: 2026-03-25T13:58:21.088978
---

## [hashtag](https://docs.gearbox.finance/curator-docs/introduction/the-market\#market-structure)    Market Structure

### [hashtag](https://docs.gearbox.finance/curator-docs/introduction/the-market\#market-structure-1)    Market Structure

Gearbox uses a hierarchical, tree-structured constraint model: Pools define global rules, Credit Managers inherit and specialize them, and Credit Accounts inherit both. Every node operates strictly within the envelopes defined by its ancestors, ensuring consistent risk and parameter discipline across all strategies.

1. **Pool (Global Constraint Layer):** Defines system-wide parameters: eligible collateral types, price sources, utilization curve, and global limits. All downstream components inherit these constraints.

2. **Credit Managers (Strategy Constraint Layer):** Each Credit Manager refines the global constraints into strategy-specific ones: position-level rules, leverage parameters, liquidation settings and more. Credit Manager configuration + Pool-level boundaries are applied to all the credit accounts.

3. **Credit Accounts (Execution Layer):** Individual accounts execute under both the global Pool constraints and the strategy-level constraints of their Credit Manager.


![](https://docs.gearbox.finance/~gitbook/image?url=https%3A%2F%2F4271965891-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fpcj4vgsOuQfPmnWXPHll%252Fuploads%252FO6FYWtNFGDBp5udaDcIW%252Fimage.png%3Falt%3Dmedia%26token%3D00ad55ed-5ed7-46f3-882a-8faac7c28e6c&width=768&dpr=3&quality=100&sign=3b249765&sv=2)

### [hashtag](https://docs.gearbox.finance/curator-docs/introduction/the-market\#how-market-rules-shape-outcomes)    How Market Rules Shape Outcomes

Understanding the rules at each level guides decision-making process for every participant:

- **For lending users (LPs and borrowers)**



  - Constraints set the credit risk and expected yield for LPs. Tighter settings reduce risk and also reduce return.

  - Borrowers must operate within market parameters, so they should review the rules before taking leverage.


- **For curators**



  - Constraints determine the target investors by fixing the risk and return profile on both supply and borrow sides.


- **For asset issuers and applications**



  - Market configuration includes parameters that shape UX: external integrations, capital capacity, and liquidation discounts influence how end users experience the product.


### [hashtag](https://docs.gearbox.finance/curator-docs/introduction/the-market\#market-specific-rules)    Market-specific rules

#### [hashtag](https://docs.gearbox.finance/curator-docs/introduction/the-market\#pool-level-rules)    Pool-level rules

If a user disagrees with these terms, they need to select another pool.

- **Total debt limit:** maximum that can be borrowed across the entire pool

- **Collateral limit:** maximum that can be borrowed against each token

- **Main Price Feed:** price source for calculating account value and triggering liquidations

- **Reserve Price Feed:** runs safety checks on operations and can block Credit Account actions to protect LPs

- **Increase Rate:** one-time fee whenever exposure to a collateral increases

- **Collateral-specific rate:** extra interest for borrowing against a given collateral

- **IRM:** utilization-based interest rate model

- **Loss Policy:** additional liquidation logic for cases that create bad debt


**Credit Manager-level rules**

If a user disagrees with these terms, they can choose another Credit Manager within the same pool.

- **Total debt limit:** maximum aggregate debt of all Credit Accounts created from this Credit Manager

- **MinDebt:** minimum required debt for a Credit Account

- **MaxDebt:** maximum permitted debt for a Credit Account

- **Liquidation Premium:** portion of collateral value paid to the liquidator during liquidation

- **Liquidation Fee:** portion of collateral value paid to the curator and Gearbox DAO during liquidation

- **Max Enabled Tokens:** number of different collateral tokens that can count toward account value

- **Interest Fee:** extra rate on top of the IRM and collateral-specific rate, split between the curator and DAO

- **List of allowed collaterals and their LT** (loan to value)

- **List of allowed adapters:** restricts which external contracts a Credit Account can use

- **Expiration Policy:** curator may set an expiration; after the cutoff date, all Credit Accounts become liquidatable regardless of Health Factor with penalties set by the expired liquidation fee and premium parameters.


[PreviousCurator's operationschevron-left](https://docs.gearbox.finance/curator-docs/introduction/curators-operations) [NextFee sharingchevron-right](https://docs.gearbox.finance/curator-docs/introduction/fee-sharing)

Last updated 3 months ago