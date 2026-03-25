---
source: https://docs.gearbox.finance/about-gearbox/reference/direct-redemptions
crawled_at: 2026-03-25T13:58:21.086534
---

## [hashtag](https://docs.gearbox.finance/about-gearbox/reference/direct-redemptions\#the-problem-constrained-instant-liquidity-leverage-stops-working-properly)    The problem: constrained instant liquidity ⇒ leverage stops working properly

Other lending protocols must treat assets with timelocked liquidity like standard tokens and rely on DEX liquidity to enable leverage. Building and maintaining deep DEX liquidity is hard, leading to thin books and low collateral limits. Furthermore, asset issuers often have to pay to seed and maintain DEX liquidity.

circle-exclamation

**This leads to fragmented UX and capital-inefficiency**, forcing users to wait for weeks or pay months worth of yield for instant liquidity

![](https://docs.gearbox.finance/~gitbook/image?url=https%3A%2F%2F2617978714-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252FviVygst6ymEvrLTl74w1%252Fuploads%252FgPAUvayybAuyVMTPOLiI%252Fimage.png%3Falt%3Dmedia%26token%3D28befb2a-a59b-4438-a915-915073906eda&width=768&dpr=3&quality=100&sign=100cd69e&sv=2)

## [hashtag](https://docs.gearbox.finance/about-gearbox/reference/direct-redemptions\#gearboxs-solution)    Gearbox's Solution

**Zero DEX Liquidity Required:** With Gearbox, leverage can go live on day one. It eliminates the need for DEX liquidity seeding, working at any size.

**Direct Integration:** Execution is handled through direct smart-contract integration, allowing deposits and withdrawals at face value.

**Benefits for users:**

- Save time up to **8 periods** of native redemption.

- Capital requirements are reduced by **10x**.

- Save fees equal to a **month of farming yield**.


## [hashtag](https://docs.gearbox.finance/about-gearbox/reference/direct-redemptions\#how-it-works)    How it works

For simplicity, we refer to the example semi-liquid asset as xVAULT, since vaults are a common example of assets with these properties. The same logic also applies to RWAs, LRTs, and other tokens with time-locked liquidity.

![](https://docs.gearbox.finance/~gitbook/image?url=https%3A%2F%2F2617978714-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252FviVygst6ymEvrLTl74w1%252Fuploads%252FaGSiKhGLJTGfKGyb4GwC%252Fimage.png%3Falt%3Dmedia%26token%3D149451e9-e871-4bd7-aaf4-34c13de559be&width=768&dpr=3&quality=100&sign=a3c35b7b&sv=2)

### [hashtag](https://docs.gearbox.finance/about-gearbox/reference/direct-redemptions\#take-leverage)    Take leverage

- User adds USDC to Credit Account and borrows 5x more to get leveraged exposure on xVAULT yield

- Credit Account deposits 6x USDC to xVAULT issuance contract and receives the xVAULT


### [hashtag](https://docs.gearbox.finance/about-gearbox/reference/direct-redemptions\#undwind-position)    Undwind position

- The Credit Account holds an xVAULT token and has an outstanding USDC debt.

- The user starts the redemption process: Credit Account sends the xVAULT token to the redemption contract.

- In return, the Credit Account receives a redemption receipt token, which represents a future claim on the underlying asset.

- The Credit Account now holds the redemption receipt token and USDC debt.


#### [hashtag](https://docs.gearbox.finance/about-gearbox/reference/direct-redemptions\#after-the-redemption-window)    After the Redemption Window:

- Once the redemption window has passed, the user can finalize the redemption.

- The Credit Account burns the redemption receipt token and receives USDC to repay debt.


circle-check

The Credit Account always stays overcollateralized, while collateral transfroms from xRWA into redemption receipt token and eventually into liquid underlying.

[PreviousRisk Configuration Dictionarychevron-left](https://docs.gearbox.finance/about-gearbox/reference/risk-configuration-dictionary) [NextUsecase: Intent-based lendingchevron-right](https://docs.gearbox.finance/about-gearbox/reference/usecase-intent-based-lending)

Last updated 3 months ago