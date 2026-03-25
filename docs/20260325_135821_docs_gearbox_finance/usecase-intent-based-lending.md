---
source: https://docs.gearbox.finance/about-gearbox/reference/usecase-intent-based-lending
crawled_at: 2026-03-25T13:58:21.086674
---

### [hashtag](https://docs.gearbox.finance/about-gearbox/reference/usecase-intent-based-lending\#the-problem)    The Problem

DeFi lending looks liquid, but behaves like a black box.

**Your capital goes into a vault.** Rates move unpredictably. Risks get pooled. When something breaks: MEV, liquidations, curator mistakes — losses are socialized. You find out the hard way it was never really your money.

**For regulated institutions, it gets worse:** comingled funds, unknown counterparties, no audit trail. Most compliance frameworks require counterparty identification and fund segregation. Pooled DeFi offers neither.

_Legacy finance offers bespoke terms, but with counterparty risk, settlement delays, and opaque execution._

* * *

### [hashtag](https://docs.gearbox.finance/about-gearbox/reference/usecase-intent-based-lending\#the-solution)    The Solution

**Post your terms. Match with counterparties. Execute on-chain.**

You don't "deposit." You define:

- Asset, size, duration

- Rate: fixed (5% APY) or reference-based (LIBOR + 2%, Aave + 3%)

- Accepted collateral and strategies

- Compliance requirements


Your order is signed and immutable. No curator can change it. No protocol upgrade can rewrite it.

When a counterparty matches your terms, the contract executes. Until then, your capital stays productive where it already is.

**You own the terms. You own the risk. You own the exit.**

* * *

### [hashtag](https://docs.gearbox.finance/about-gearbox/reference/usecase-intent-based-lending\#how-it-works)    How It Works

Step

1️⃣

**Post** — Define exact terms: rate, collateral, duration, compliance gates. Sign onchain.

2️⃣

**Match** — Engine pairs compatible orders with counterparty verification. No gatekeepers.

3️⃣

**Execute** — Isolated pool + credit account deployed with your exact parameters.

4️⃣

**Exit** — Sell position on secondary market anytime, or wait for maturity.

No idle capital. No comingled funds. No curator risk.

* * *

### [hashtag](https://docs.gearbox.finance/about-gearbox/reference/usecase-intent-based-lending\#why-gearbox)    Why Gearbox

Capability

Benefit

🎯

**Predictable Rates**

Fixed or reference-based (LIBOR, Aave).

You define the formula: no utilization roulette.

🔗

**Controlled Composability**

Lender defines allowed strategies.

Borrower executes within boundaries: transparent, on-chain enforced.

🏦

**Custom Collateral**

Tokenized equities, private credit, real estate.

Each deal: own oracle, own risk params.

🔄

**Secondary Market**

Sell active positions anytime.

Turn illiquid terms into liquid exits.

🔒

**No Curator Risk**

Once matched, the contract is final.

No vault-level loss sharing. No surprises.

📋

**Regulatory Alignment**

No comingled funds, clear audit trails, counterparty-specific compliance.

* * *

### [hashtag](https://docs.gearbox.finance/about-gearbox/reference/usecase-intent-based-lending\#regulatory-alignment)    Regulatory Alignment

Traditional DeFi pools create compliance barriers. Intent-based lending solves them:

Requirement

✅ Solution

👤

**Know Your Counterparty**

Direct matching. Verifiable filtering of participants.

🔒

**No Comingling**

Isolated infrastructure per deal. Capital never mixes.

📝

**Audit Trail**

On-chain record: who, what, when, all transactions.

✓

**Compliance Gates**

Per-deal KYC/AML, jurisdiction, accreditation checks.

🛡️

**Risk Segregation**

One default doesn't cascade to other positions.

This structure aligns with emerging regulatory frameworks for institutional DeFi participation.

* * *

### [hashtag](https://docs.gearbox.finance/about-gearbox/reference/usecase-intent-based-lending\#rwa-collateral)    RWA Collateral

Collateral Type

Example

📈

Tokenized Securities

Borrow USDC against S&P 500 ETF tokens

💼

Private Credit

Collateralize with tokenized loan tranches

🏠

Real Estate

Borrow against tokenized property

🏛️

T-Bills

Treasury tokens as pristine collateral

Custom price feeds, LTV ratios, liquidation parameters—negotiated per intent.

* * *

### [hashtag](https://docs.gearbox.finance/about-gearbox/reference/usecase-intent-based-lending\#capital-efficiency)    Capital Efficiency

Traditional Pool

Intent-Based

💰 Capital

❌ Locked on deposit

✅ Productive until match

📊 Rates

❌ Utilization-driven volatility

✅ Defined formula (fixed or reference-based)

🏦 Collateral

❌ Single profile

✅ Custom per agreement

⚠️ Risk

❌ Socialized losses

✅ Isolated per deal

🚪 Exit

❌ Wait for utilization

✅ Secondary market anytime

* * *

### [hashtag](https://docs.gearbox.finance/about-gearbox/reference/usecase-intent-based-lending\#product-preview)    Product Preview

Both sides define their exact terms: asset, rate (fixed or reference-based), duration, LTV, and counterparty compliance requirements (KYC, jurisdiction, institutional status).

Lender View

Borrower View

![](https://docs.gearbox.finance/~gitbook/image?url=https%3A%2F%2F2617978714-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252FviVygst6ymEvrLTl74w1%252Fuploads%252FIBGqdxjWpnPHU91F5pOY%252Fintent-lending-lender-ui.png%3Falt%3Dmedia%26token%3Dd802a9a2-b91b-4766-bb2e-e61cad08d9fa&width=300&dpr=3&quality=100&sign=8f7bf683&sv=2)

![](https://docs.gearbox.finance/~gitbook/image?url=https%3A%2F%2F2617978714-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252FviVygst6ymEvrLTl74w1%252Fuploads%252FmYpmfGVJ5QYQnU9bGEEq%252Fintent-lending-borrower-ui.png%3Falt%3Dmedia%26token%3D45a52211-89d4-4da2-be22-e0a124f7a273&width=300&dpr=3&quality=100&sign=f7d25e61&sv=2)

* * *

### [hashtag](https://docs.gearbox.finance/about-gearbox/reference/usecase-intent-based-lending\#next-step)    Next Step

Interested in institutional-grade DeFi lending with predictable rates, custom collateral, and compliance controls?

**Contact the Gearbox team** to discuss pilot programs for intent-based credit markets.

[PreviousUsecase: Direct Redemptionschevron-left](https://docs.gearbox.finance/about-gearbox/reference/direct-redemptions) [NextUsecase: Faster RWA settlement with leveragechevron-right](https://docs.gearbox.finance/about-gearbox/reference/usecase-faster-rwa-settlement-with-leverage)

Last updated 2 months ago