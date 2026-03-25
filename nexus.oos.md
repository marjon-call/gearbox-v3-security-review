# Out of Scope

## Known Issues / Accepted Risks

- Bugs already documented in GitHub `/issues` pages of the in-scope repositories are ineligible.
- V1/V2 legacy contracts are only in scope for Critical and High severity impacts.

## In-Scope Impacts (Smart Contracts Only)

Only the following attack impacts are eligible:

**Critical ($20,000 - $200,000, capped at 10% of economic damage):**
- Direct theft of any user funds, whether at-rest or in-motion, other than unclaimed yield
- Permanent freezing of funds
- Insolvency
- Loss of pool funds, credit account funds, or treasury funds

**High ($5,000 - $20,000):**
- Theft of unclaimed yield
- Permanent freezing of unclaimed yield
- Temporary freezing of funds

**Medium ($1,000 - $5,000):**
- Smart contract unable to operate due to lack of funds
- Block stuffing for profit
- Griefing (no profit motive for attacker, but damage to users or protocol)
- Theft of gas
- Unbounded gas consumption

**Low ($1,000):**
- Smart contract fails to deliver promised returns, but doesn't lose value

## Out of Scope: Everything Else

Any impact or vulnerability type not listed above is out of scope, including but not limited to:

- Incorrect data supplied by third-party oracles (oracle manipulation/flash loan attacks are NOT excluded)
- Basic economic governance attacks (e.g. 51% attack)
- Lack of liquidity
- Best practice critiques
- Sybil attacks
- Centralization risks
- Admin key / trusted role issues (curator/DAO privileges are by design)
- Issues in OpenZeppelin library code
- Issues in forge-std test library
- Issues in vendored dependencies (node_modules/, lib/)
- Denial of service without fund impact
- Gas optimization issues
- Informational / best practice findings
- Vulnerabilities only exploitable on testnets or requiring mainnet state manipulation beyond forking
- Issues requiring access to admin/curator/DAO roles
- Files in `contracts/test/` directories of any in-scope repository

## Program Rules

- PoC required for all severities (code-based only)
- KYC required for payout
- Testing on local forks only (no mainnet or testnet interaction)
- No testing with pricing oracles or third-party smart contracts on live networks
- No social engineering attempts
- No denial of service attacks
- No automated testing generating significant traffic
- No public disclosure of unpatched vulnerabilities
- Primacy of Impact applies to Critical and High severity smart contract impacts
- In-scope version constant for deployed contracts is `"3_00"` (adapters use `_gearboxAdapterVersion`)
