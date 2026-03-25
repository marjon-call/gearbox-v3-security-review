---
source: https://docs.gearbox.finance/curator-docs/introduction/fee-sharing
crawled_at: 2026-03-25T13:58:21.088842
---

## [hashtag](https://docs.gearbox.finance/curator-docs/introduction/fee-sharing\#fee-sharing)    Fee sharing

### [hashtag](https://docs.gearbox.finance/curator-docs/introduction/fee-sharing\#what-fees-does-gearbox-take)    What fees does Gearbox take?

- Interest Fee
Fee taken from the total interest paid by borrower. Paid when user repays debt

- Liquidation Fee
Fee taken from liquidated collateral


* * *

### [hashtag](https://docs.gearbox.finance/curator-docs/introduction/fee-sharing\#who-set-the-fees-value)    Who set the fees value?

Both Interest Fee and Liquidation fee is controlled only by a Curator.

* * *

### [hashtag](https://docs.gearbox.finance/curator-docs/introduction/fee-sharing\#accrued-fees-as-insurance-buffer)    Accrued fees as insurance buffer

Both Curator and DAO fees are accumulated on Treasury Splitter contract which is unique for every curator. Curator and DAO have to claim accrued fees from the contract.

If a liquidation happens with bad debt, fees from Treasury Splitter contract are burnt to cover loss, so unclaimed fees act as an insurance buffer.

* * *

### [hashtag](https://docs.gearbox.finance/curator-docs/introduction/fee-sharing\#how-is-the-fee-split-between-curator-and-gearbox-dao)    How is the fee split between Curator and Gearbox DAO?

All the fees taken by the protocol are split 50/50 between DAO and Curator by default.

To change this proportion both Gearbox DAO and Curator should sign transactions on TreasurySplitter contract (requires DAO proposal).

* * *

### [hashtag](https://docs.gearbox.finance/curator-docs/introduction/fee-sharing\#practical-considerations)    Practical considerations

Both Interest and Liquidation fees are set on Credit Manager level. Some examples when it can be useful:

- Charge 0% fee on first 5,000,000 USDC borrowed:



  - Create Credit Manager with limit of 5,000,000 and set its fee to 0%

  - Once the limit is reached set it to 0. It will allow existing CM users to stay at 0% while disallowing new positions to be opened

  - Create a new Credit Manager with nonzero Interest Fee keeping other parameters untouched. That will result in new users opening positions with nonzero fee.


- Charge higher fee for borrowing at exclusive terms:



  - Create Credit Manager specifically for collaterals with boosts negotiated by curator

  - Projects issuing the collateral may have private lp deals or offer higher rewards for position opened for specified period of time. Curator may charge additional fee for bringing the opportunity to borrowers


![](https://docs.gearbox.finance/~gitbook/image?url=https%3A%2F%2F494588385-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252F9n0QLqkiJru3BYkpyr8F%252Fuploads%252FmFaSnxyx1xPoIttnIeF3%252Ffees.jpg%3Falt%3Dmedia%26token%3D982abc4c-aeb6-4dce-83cc-173f9bb313aa&width=768&dpr=3&quality=100&sign=24ecbe81&sv=2)

[PreviousThe Marketchevron-left](https://docs.gearbox.finance/curator-docs/introduction/the-market) [NextCuration planschevron-right](https://docs.gearbox.finance/curator-docs/introduction/curation-plans)

Last updated 3 months ago