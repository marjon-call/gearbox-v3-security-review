---
source: https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/revoke-allowances
crawled_at: 2026-03-25T13:58:21.092355
---

Revoke Credit Account's token approvals to external contracts.

> For Solidity implementation, see [Revoke Allowances](https://docs.gearbox.finance/dev/solidity-guide/multicalls#revoke-allowances).

## [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/revoke-allowances\#why)    Why

You revoke allowances when:

- **Security incident** \- Third-party contract may be compromised

- **Legacy cleanup** \- Old accounts may have stale approvals from previous Gearbox versions

- **Defense in depth** \- Proactively remove unnecessary approvals


Current Gearbox V3 automatically resets allowances to 1 after each interaction. However, older accounts from V2.1 may still have active allowances to external protocols.

## [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/revoke-allowances\#what)    What

`revokeAdapterAllowances` resets token approvals from your Credit Account to specified contracts:

1. You specify which (spender, token) pairs to revoke

2. Credit Account sets allowance to 1 for each pair

3. External contracts can no longer spend those tokens


**Note:** Allowance is set to 1, not 0, due to gas optimization (writing non-zero to non-zero is cheaper than writing zero).

## [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/revoke-allowances\#how)    How

Copy

```
import { encodeFunctionData } from 'viem';
import { iCreditFacadeV300MulticallAbi } from '@gearbox-protocol/sdk';

// Define which approvals to revoke
const revocations = [\
  {\
    spender: uniswapRouterAddress,\
    token: usdcAddress,\
  },\
  {\
    spender: curvePoolAddress,\
    token: daiAddress,\
  },\
];

const calls = [\
  {\
    target: creditFacadeAddress,\
    callData: encodeFunctionData({\
      abi: iCreditFacadeV300MulticallAbi,\
      functionName: 'revokeAdapterAllowances',\
      args: [revocations],\
    }),\
  },\
];

await market.creditFacade.write.multicall([creditAccountAddress, calls]);
```

### [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/revoke-allowances\#check-existing-allowances)    Check Existing Allowances

Before revoking, you might want to see what allowances exist:

Copy

```
import { erc20Abi, getContract } from 'viem';

const token = getContract({
  address: tokenAddress,
  abi: erc20Abi,
  client: publicClient,
});

// Check allowance from Credit Account to a spender
const allowance = await token.read.allowance([\
  creditAccountAddress,\
  spenderAddress,\
]);

if (allowance > 1n) {
  console.log(`Credit Account has ${allowance} allowance to ${spenderAddress}`);
}
```

### [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/revoke-allowances\#revoke-all-known-adapters)    Revoke All Known Adapters

If you want to revoke all adapter allowances for a token:

Copy

```
// Get all adapters from Credit Manager
const adapters = await creditManager.read.adapters();

// Build revocations for all adapters
const revocations = adapters.map(adapter => ({
  spender: adapter,
  token: tokenAddress,
}));

const calls = [\
  {\
    target: creditFacadeAddress,\
    callData: encodeFunctionData({\
      abi: iCreditFacadeV300MulticallAbi,\
      functionName: 'revokeAdapterAllowances',\
      args: [revocations],\
    }),\
  },\
];
```

## [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/revoke-allowances\#gotchas)    Gotchas

### [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/revoke-allowances\#usually-not-needed-in-v3)    Usually Not Needed in V3

Gearbox V3 automatically resets allowances after each adapter interaction. This function exists mainly for:

1. Legacy accounts migrated from V2.1

2. Paranoid security posture

3. Specific incident response


If you're using a fresh V3 account, allowances are already minimal.

### [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/revoke-allowances\#revocation-struct-format)    Revocation Struct Format

The `RevocationPair` struct has two fields:

Copy

```
interface RevocationPair {
  spender: Address;  // Contract that has the allowance
  token: Address;    // Token that was approved
}
```

Both must be valid addresses. Invalid addresses may cause the call to revert or have no effect.

### [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/revoke-allowances\#sets-to-1-not-0)    Sets to 1, Not 0

For gas efficiency, allowances are set to 1 instead of 0:

Copy

```
// Before revocation: allowance = 1000000000000000000 (1 token)
// After revocation: allowance = 1 (essentially zero for practical purposes)
```

An allowance of 1 wei is functionally zero for any realistic token amount.

### [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/revoke-allowances\#cant-revoke-non-existent-allowances)    Can't Revoke Non-Existent Allowances

Revoking an allowance that doesn't exist (already 0 or 1) is a no-op - it won't revert, but wastes gas.

### [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/revoke-allowances\#adapter-vs-external-contract)    Adapter vs External Contract

Revocations target the **spender** (usually an adapter), not the underlying protocol:

Copy

```
// The adapter has the allowance, not Uniswap directly
const revocations = [\
  {\
    spender: uniswapAdapter,  // Adapter address, not Uniswap Router\
    token: usdcAddress,\
  },\
];
```

Adapters are what actually interact with your Credit Account's tokens.

### [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/revoke-allowances\#batch-multiple-revocations)    Batch Multiple Revocations

You can revoke multiple (spender, token) pairs in one call:

Copy

```
// Efficient - single call
const revocations = [\
  { spender: adapter1, token: usdc },\
  { spender: adapter1, token: dai },\
  { spender: adapter2, token: usdc },\
];
args: [revocations]

// Less efficient - multiple calls
[\
  { args: [[{ spender: adapter1, token: usdc }]] },\
  { args: [[{ spender: adapter1, token: dai }]] },\
  { args: [[{ spender: adapter2, token: usdc }]] },\
]
```

### [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/revoke-allowances\#when-to-actually-use-this)    When to Actually Use This

Real scenarios where revocation makes sense:

1. **Third-party exploit:** A protocol Gearbox integrates with gets hacked. Revoke allowances to that protocol's adapter as a precaution.

2. **Account migration:** Moving from V2.1 account with old allowances to ensure clean state.

3. **Compliance requirement:** Some regulatory frameworks require revoking unused approvals.

4. **Personal security policy:** You want explicit control over all approvals.


For normal operations, V3's automatic reset is sufficient.

## [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/revoke-allowances\#see-also)    See Also

- [Making External Calls](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/making-external-calls) \- How adapters use allowances

- [Enabling/Disabling Tokens](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/enabling-disabling-tokens) \- Related account management

- [Credit Accounts](https://docs.gearbox.finance/dev/sdk-guide-typescript/credit-accounts) \- Account overview and management


[PreviousCollateral Check Paramschevron-left](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/collateral-check-params) [NextUse Caseschevron-right](https://docs.gearbox.finance/dev/sdk-guide-typescript/use-cases)

Last updated 2 months ago