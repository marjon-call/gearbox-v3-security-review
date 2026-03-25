# Gearbox V3 — PoC Guide

## Overview

Gearbox is a permissionless lending protocol providing composable undercollateralized leverage on Ethereum mainnet. The protocol uses a "wholesale bank" model: Pools lend to Credit Suites (not directly to users), and each Credit Suite manages isolated Credit Account smart contract wallets for borrowers.

## In-Scope Repositories (Pinned Commits)

| Repository | Commit | Contents |
|---|---|---|
| core-v3 | `e16559ae82f0f24c3dc29693c444f40d676ebff9` | Pools, Credit Managers, Credit Facades, Credit Configurators, Price Oracle, Governance (Gauge, GearStaking, ControllerTimelock) |
| integrations-v3 | `302c635e67c0017f5f7d91d9c4c56199c624c4f6` | Adapters (Uniswap, Curve, Yearn, Aave, Convex, Balancer, Lido, ERC4626), Zappers |
| oracles-v3 | `c6e4bd0a42331daeec599f3d8a688fab79f9879a` | Price feeds (Composite, Curve LP, Yearn, ERC4626, Redstone, Bounded, Zero) |
| governance | `c90434702c163f3f1c2cb4db90cece525160ee07` | Governor, Create2Factory |

## Chain

Ethereum Mainnet only.

## PoC Template

Use `test/PoC.t.sol`. It contains:
- Minimal interfaces for all major protocol contracts
- All deployed mainnet contract addresses (no proxies — Gearbox V3 is non-upgradeable)
- Common external token addresses (WETH, USDC, USDT, WBTC, DAI, stETH, wstETH)
- A `setUp()` that forks Ethereum mainnet via `MAINNET_RPC_URL`

### Running PoC Tests

```bash
forge test --fork-url $MAINNET_RPC_URL --match-contract PoCTest -vvv
```

### Key Architecture Notes

1. **Check-on-Exit Model:** The protocol only validates solvency (HF >= 1) at the END of a multicall. Intermediate states can be temporarily insolvent. This is by design but is a key attack surface.

2. **Health Factor:** `HF = TWV / TotalDebt` where `TWV = SUM[min(Quota_i, Balance_i * Price_i * LT_i)]`. The `min()` with quota is critical.

3. **Dual Oracle:** Safe Price = `min(Main, Reserve)` used for withdrawals/borrowing. Liquidations use only the Main Feed.

4. **Credit Manager / Facade / Configurator:** Three-contract pattern. Users interact via CreditFacade multicalls. CreditManager holds the logic. CreditConfigurator is admin-only with 24h timelock.

5. **All contracts are direct deployments (no proxies).** The addresses in the PoC template are the actual implementation contracts.

6. **CF/CC addresses are mutable on-chain** — CreditManagers can have their facades and configurators updated. The PoC template includes the scope-listed addresses but the current on-chain state may differ.

7. **Adapter Security Pattern:** Adapters must use `creditFacadeOnly` modifier, override recipients to Credit Account, and reset approvals to 1 after use.

## Bug Bounty Rules (Immunefi)

- **Rewards:** Critical $20K-$200K, High $5K-$20K, Medium $1K-$5K, Low $1K
- **PoC required** for all severities (code-based only)
- **Testing:** Local forks only — NO mainnet or testnet interaction
- **KYC required** for payout
- **Primacy of Impact** applies to Critical and High severity
- **Known issues:** Bugs already in GitHub `/issues` pages are ineligible
- **In-scope impacts:** Loss of pool/credit account/treasury funds, fund freezing, gas drainage, block stuffing, contract failure to deliver returns

## Source Code Layout

```
src/
├── core-v3/          # Core protocol (Pool, CreditManager, CreditFacade, etc.)
├── integrations-v3/  # Adapters and Zappers
├── oracles-v3/       # Price feeds
└── governance/       # Governor, Create2Factory
```

All source is symlinked from `deps/` where the full cloned repos live (with node_modules for dependency resolution).

## Protocol Documentation

See `gearbox-docs-summary.md` in the project root for a comprehensive summary of the protocol documentation.
