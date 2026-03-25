# Gearbox V3 — Security Review

Permissionless lending protocol providing composable undercollateralized leverage on Ethereum mainnet.

## Scope

4 repositories at pinned commits:
- **core-v3** (`e16559a`) — Pools, Credit Managers, Credit Facades, Price Oracle, Governance
- **integrations-v3** (`302c635`) — Adapters (Uniswap, Curve, Yearn, Aave, Convex, Balancer, Lido, ERC4626), Zappers
- **oracles-v3** (`c6e4bd0`) — Price feeds (Composite, Curve LP, Yearn, ERC4626, Redstone, Bounded, Zero)
- **governance** (`c904347`) — Governor, Create2Factory

182 source files, ~21,800 SLOC.

## Building

```bash
forge build
```

## Running PoC Tests

```bash
forge test --fork-url $MAINNET_RPC_URL --match-contract PoCTest -vvv
```

## Project Structure

```
src/                    # In-scope source (symlinks to deps/*/contracts/)
  core-v3/              # Core protocol contracts
  integrations-v3/      # Adapters and zappers
  oracles-v3/           # Price feeds
  governance/           # Governor, Create2Factory
deps/                   # Full cloned repos with dependencies
test/PoC.t.sol          # PoC test template
nexus.scope.md          # In-scope file paths
poc.md                  # PoC guidance and bounty rules
gearbox-docs-summary.md # Protocol documentation summary
```

## Bug Bounty

Immunefi: https://immunefi.com/bug-bounty/gearbox/scope/

Critical $20K-$200K | High $5K-$20K | Medium $1K-$5K | Low $1K
