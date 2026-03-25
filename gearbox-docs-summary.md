# Gearbox Protocol — Documentation Summary

> Compiled from 101 pages of docs.gearbox.finance for security review purposes.

---

## 1. Protocol Overview

Gearbox is a **permissionless lending protocol** that provides composable, undercollateralized leverage on Ethereum. It follows a "wholesale bank" model:

- **Pools** (wholesale bank) — Passive ERC-4626 vaults that issue non-rebasing Diesel Tokens (dTokens). Pools do NOT lend directly to users. They lend to approved Credit Suites under strict **debt ceilings**.
- **Credit Suites** (retail branches) — Each borrows from the Pool to fund individual Credit Accounts. Each suite has unique risk configs, allowed assets, and adapters.
- **Credit Accounts** — Isolated smart contract wallets owned by borrowers. Bundle collateral + debt + execution routes in one contract.

**Key Design Principle:** Loss from any single Credit Suite is bounded by its debt ceiling. If one suite suffers catastrophic failure, the Pool's exposure is capped.

---

## 2. Credit Account Architecture

### Check-on-Exit Model
The protocol does NOT restrict individual actions within a transaction. It uses **optimistic execution** — only the final state is validated:
- HF >= 1 at end of multicall => transaction commits
- HF < 1 => entire transaction reverts

Intermediate states CAN be temporarily insolvent. This is both a feature (composability) and a risk surface (flash loan manipulation within multicalls).

### Three-Contract Design
1. **Credit Manager** — Central logic. Maintains ledger of all Credit Accounts, tracks debt/collateral, stores adapter registry and token allowlist, contains HF calculation logic.
2. **Credit Facade** — User-facing entry point. Handles multicall execution, implements solvency checks, manages user permissions.
3. **Credit Configurator** — Admin interface for Market Curators. Adjusts risk parameters with mandatory **24-hour timelock** for critical changes.

### Health Factor Calculation
```
HF = Total Weighted Value (TWV) / Total Debt

TWV = SUM[ min(Quota_i, Balance_i * Price_i * LT_i) ] / Price_underlying
Total Debt = principal + accrued interest + quota fees
```

The `min()` with Quota ensures collateral cannot secure more debt than its allocated quota limit.

---

## 3. Pool System

### ERC-4626 Vaults
- Standard `deposit`, `mint`, `withdraw`, `redeem` + `convertToShares`, `convertToAssets`
- Diesel Rate starts at 1 RAY (10^27), grows as interest accrues
- **Non-rebasing** — yield accrues through exchange rate appreciation

### Access Control
- **Only whitelisted Credit Managers** can call `lendCreditAccount` and `repayCreditAccount`
- Regular users cannot directly borrow from pools

### Yield Sources
- Base interest from borrower principal (IRM-driven)
- Quota Revenue from collateral-specific fees

### Interest Rate Model — Two-Kink Piecewise Linear
Three zones:
1. **Growth Zone** (0% to U1): Slow rate increase
2. **Optimal Zone** (U1 to U2): Stable/moderate rates
3. **Liquidity Crunch Zone** (> U2): Rates spike aggressively

If `isBorrowingMoreU2Forbidden` is enabled, new borrowing reverts once utilization >= U2. This reserves liquidity for LP withdrawals.

**Total Borrower Cost = Base Rate + Quota Rate + Interest Fee**

---

## 4. Quota System (Concentration Risk Management)

### Quota Limits
Hard caps on total debt collateralized by a specific token across ALL Credit Managers per pool. When reached:
- New accounts cannot use that collateral
- Existing accounts cannot increase debt backed by it
- Repayments/closures always allowed

### Quota Rates
Additional per-asset interest rate premium:
- Low-risk collateral (WETH) may have 0% quota rate
- High-risk assets get premium (e.g., +5%)

### Quota Increase Fee
One-time fixed % fee charged when a user increases their quota. Added to debt (changes HF immediately).

### Per-Account Quota Maximum
`8 * maxDebt` per asset per account.

---

## 5. Oracle System

### Dual-Oracle Architecture
Two independent price feeds per asset:
1. **Main Feed** — Authoritative for liquidation triggers
2. **Reserve Feed** — Safety check for user operations

**Safe Price = min(Main, Reserve)** — used for all operations that reduce collateralization (withdrawals, borrowing). Creates automatic circuit breaker on feed divergence.

- **Liquidations use ONLY the Main Feed**
- If Reserve Feed is broken, liquidations still proceed but user withdrawals are blocked

### Price Feed Types
1. **Spot Feeds** — Chainlink, Redstone (push + pull), Pyth
2. **TWAP Feeds** — Dampens volatility for Curve LPs, Pendle PTs, long-tail assets
3. **Fundamental Feeds** — Derived from on-chain backing (`convertToAssets`, `getRate`) for ERC-4626, LSTs, stablecoins
4. **Bounded Feeds** — Cap stablecoins at $1.00, cap LSTs at backing ratio

### Standards
- ALL prices normalized to **8 decimals** (1 USD = 100,000,000)
- **Staleness enforcement** — each feed has a staleness period; stale feeds revert transactions
- On-demand feeds (Pyth, Redstone) must be pushed as first calls in multicall

---

## 6. Liquidation Mechanics

### Triggers
- HF < 1
- Credit Manager reached maturity/expiration date

### Partial Liquidation (Deleverage)
- Sells only enough collateral to restore HF to target
- Triggered when HF drops below `minHF` (typically still > 1)
- Reduced premium vs full liquidation
- **Bots are fully permissionless** — anyone can deploy

### Full Liquidation
- Liquidator repays total debt, claims collateral at discount
- `LiquidatorProfit = TotalValue * LiquidationPremium - GasCost`
- `LiquidationFee` goes to Curator + DAO

### Bad Debt Resolution
1. Unclaimed protocol fees (Curator/DAO share) burned to cover deficit
2. If insufficient, remaining loss **socialized among LPs** via reduced Diesel Token exchange rate

### Loss Policy (Aliased Pricing)
Prevents liquidation cascades during flash crashes:
1. Is HF < 1 using Main Feed? -> If no, healthy.
2. Is collateral < debt (bad debt)? -> If no, normal liquidation.
3. Is HF < 1 using **Aliased Feed** (fundamental price)? -> If no, **liquidation BLOCKED** (market dislocation assumed). If yes, fundamentally insolvent — liquidation proceeds.

**Risk:** If the fundamental price oracle is wrong or manipulable, bad debt accumulates while liquidations are blocked.

---

## 7. Adapter System

### Security Model
Credit Accounts are isolated by default — cannot interact with external protocols without adapters. Adapters provide sanitized interfaces with:

1. **`creditFacadeOnly` modifier** — ALL external functions must use this. Without it, attackers could call adapter functions directly.
2. **Recipient Override** — ALWAYS hardcodes recipient as Credit Account. Never accepts user-specified recipients (prevents fund extraction).
3. **Safe Approval Pattern** — Approvals reset to 1 (not 0) after each operation.
4. **Token State Management** — Adapters update enabled tokens on Credit Account.
5. **Diff Functions** — `depositDiff(leftoverAmount)` pattern for chained operations with unknown amounts.

Adapters should be **stateless** (except immutables), thin wrappers with no business logic.

---

## 8. Governance & Access Control

### Three Authority Layers
1. **Protocol DAO** (global) — Manages codebase, approves versions, governs Bytecode Repository. **Cannot** change risk parameters of live markets or access pool funds.
2. **Instance Owner** (per-chain) — Technical multisig (4/12). Manages Price Feed Store. Cannot affect market configurations.
3. **Market Curators** (per-market) — Set risk parameters only. Non-custodial.

### Curator Role Architecture
| Role | Powers | Constraints |
|------|--------|------------|
| Administrator | All risk parameter changes | 24-hour mandatory timelock |
| Emergency Admin | Pause, disable adapters/tokens, reduce debt limits to zero | Can only REDUCE risk, never increase |
| Fee Multisig | Fee recipient | - |
| Emergency Liquidator | Liquidate when paused | - |

### Immutable Parameters (Set at CM Deployment)
- Interest Fee
- MinDebt / MaxDebt
- Max Enabled Tokens

These cannot be changed by ANY role after deployment. Changing requires deploying a new Credit Manager.

### V3.0 Multisigs (Ethereum)
- **Technical Guard (6/12):** 2-day timelock
- **Veto/Unpause (4/12):** Can only block, not propose
- **Pause (1/1):** Two analytical addresses, can only pause
- **Treasury Guard (5/10):** Protocol fee management

---

## 9. Insurance & Solvency Reserves

### TreasurySplitter Contract
- All protocol fees flow through `TreasurySplitter`
- Target `tokenInsuranceAmount` defined (e.g., 100K USDC)
- **Below target:** 100% of revenue retained, no distribution
- **Above target:** Only surplus distributed to DAO/Curators

### Insurance Fund
- Held in **dTokens** (LP shares) of the pool it insures
- On bad debt: Pool burns Treasury's dTokens to cover loss
- **Does NOT cover software hacks** — only liquidation bad debt
- Changes require **dual-signature: Curator + DAO**

### Fee-as-Insurance
Unclaimed fees in TreasurySplitter are burned to cover bad debt. This creates a race condition: curators may want to claim fees before bad debt events.

---

## 10. Key Operational Details

### Multicall Patterns
- Price updates (`onDemandPriceUpdate`) MUST be first in calls array
- Slippage protection: `storeExpectedBalances` -> operations -> `compareBalances`
- Cannot call `storeExpectedBalances` twice without intervening `compareBalances`
- Approve tokens to **Credit Manager** (NOT Facade)

### Debt Management Constraints
- **One debt update per block** — cannot increase AND decrease in same block
- Must zero all quotas BEFORE full debt repayment
- Debt must stay in range [minDebt, maxDebt] or be exactly 0
- Forbidden tokens block borrowing
- Per-block borrowing limit: `maxDebt * multiplier`

### Token Management
- Balance of 0 and 1 treated identically (dust handling)
- Disabled tokens remain on account but excluded from HF — **liquidators can claim disabled token balances as bonus**
- Forbidden tokens block borrowing, withdrawals, and quota increases
- Max enabled tokens limit per Credit Manager

### Safe Pricing on Withdrawals
When ANY withdrawal occurs in a multicall, the final health check uses `min(mainPrice, reservePrice)` for ALL collateral. An account healthy at main prices may fail under safe pricing. Some tokens have zero reserve price — any withdrawal fails if such tokens are enabled.

### Phantom Token Unwrapping
Phantom tokens (e.g., staked positions) auto-unwrapped on withdrawal with no slippage protection.

---

## 11. Bytecode Repository & Deployment

### On-Chain Verified Deployment
- **SSTORE2** stores init code immutably on Ethereum
- DAO whitelists auditor addresses; auditors sign `bytecodeHash` via **EIP-712**
- `deploy` function checks `isBytecodeAudited` — rejects unverified bytecode
- **CREATE2** for deterministic, consistent addresses across chains
- DAO can permanently forbid specific `initCode` hashes via `forbidInitCode`

### Permissionless Market Creation
- Anyone can deploy a Market Configurator via factory (no DAO approval)
- Factory enforces only DAO-approved bytecode from Bytecode Repository
- Deterministic deployment: same addresses across all EVM chains

### Key System Addresses (Deterministic)
- Address Provider: `0xF7f0...f38`
- Bytecode Repository: `0x1cE2...f9A`
- Market Configurator Factory: `0x7D60...034`
- Price Feed Store: `0x74A8...1cB`

---

## 12. Advanced Use Cases

### Direct Redemptions
For assets with timelocked liquidity (RWAs, LRTs):
- Credit Account sends asset to redemption contract
- Holds redemption receipt token as collateral during settlement
- After redemption window: burns receipt, receives underlying, repays debt
- Receipt token must be properly priced as collateral throughout

### RWA Integration
- Credit Accounts call issuer mint/redeem contracts directly (no DEX needed)
- Pending-deposit tokens and redemption receipts configured as valid collateral
- Up to 8x leverage on tokenized securities

### Prediction Markets
- Dual-oracle with TWAP cross-check for manipulation resistance
- **LT ramping** — gradually reduces exposure as markets approach maturity
- Loss policy prevents liquidation cascades

### Account Abstraction
- Credit Accounts abstracted into wallet-native credit lines
- Tokens auto-recognized as collateral
- Integration with payment rails (Gnosis Pay, Holyheld)

---

## 13. Audit-Critical Invariants & Attack Surfaces

### Core Invariants
1. Pool lends only to whitelisted Credit Managers
2. Credit Manager never holds funds — only orchestrates transfers
3. HF >= 1 after every multicall (check-on-exit)
4. Emergency Admin can only reduce risk, never increase
5. 24-hour timelock on all Administrator parameter changes
6. DAO cannot modify live market parameters or access pool funds
7. `min(Quota, Balance * Price * LT)` in TWV prevents quota circumvention
8. Only DAO-approved bytecode can be deployed via factories

### Key Attack Surfaces
1. **Adapter vulnerabilities** — Missing `creditFacadeOnly`, recipient override, or approval reset
2. **Oracle manipulation** — Stale feeds, incorrect decimals, fundamental price gaming
3. **Dual-oracle divergence** — Loss policy blocking liquidations while bad debt accumulates
4. **Flash loan attacks within multicalls** — Intermediate insolvent states are allowed
5. **Disabled token value** — Liquidators claim bonus; users may not realize value is excluded from HF
6. **Phantom token unwrapping** — No slippage protection on auto-unwrap
7. **Quota limit exhaustion** — Can prevent new positions on critical collateral
8. **Insurance fund circularity** — Insurance held in dTokens of the pool it insures
9. **Fee-claiming race condition** — Curators front-running bad debt events to claim fees
10. **Instance Owner power** — 4/12 threshold controls Price Feed Store (critical trust boundary)
11. **Receipt token pricing** — Illiquid, non-standard assets used as collateral during redemption windows
12. **Per-block debt limit bypass** — Check implementation of `maxDebtPerBlockMultiplier`

---

## 14. Protocol Audits & Bug Bounty

- Audited by ABDK, ChainSecurity, Sigma Prime, MixBytes
- All verified bytecode in on-chain Bytecode Repository
- **Immunefi Bug Bounty:** Low $1K, Medium $5K, High $20K, Critical $200K
- PoC required for all severities
- Testing: **Local forks only** — no mainnet or testnet
- Known issues in GitHub `/issues` are ineligible
