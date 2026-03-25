---
source: https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/collateral-check-params
crawled_at: 2026-03-25T13:58:21.092142
---

Optimize gas and set minimum health factor for collateral checks.

> For Solidity implementation, see [Setting Collateral Check Params](https://docs.gearbox.finance/dev/solidity-guide/multicalls#setting-collateral-check-params).

## [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/collateral-check-params\#why)    Why

You set collateral check params when:

- **Optimizing gas** \- Hint which tokens cover the debt to skip unnecessary oracle calls

- **Risk management** \- Enforce a minimum health factor above 1.0

- **Large accounts** \- Many enabled tokens make default checks expensive

- **Automated systems** \- Bots can benefit from consistent gas costs


The collateral check iterates through enabled tokens, summing value until it exceeds debt. Hints tell it which tokens to check first, potentially skipping expensive oracle calls.

## [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/collateral-check-params\#what)    What

`setFullCheckParams` configures two things:

1. **Collateral hints** \- Token masks to prioritize during the check

2. **Min health factor** \- Minimum acceptable HF (in basis points, 10000 = 1.0)


If you know your USDC and WETH cover the debt, pass their masks as hints. The check evaluates them first and may stop early without checking other tokens.

## [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/collateral-check-params\#how)    How

### [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/collateral-check-params\#basic-usage-with-hints)    Basic Usage with Hints

Copy

```
import { encodeFunctionData } from 'viem';
import { iCreditFacadeV300MulticallAbi, creditManagerAbi } from '@gearbox-protocol/sdk';
import { getContract } from 'viem';

const creditManager = getContract({
  address: cmAddress,
  abi: creditManagerAbi,
  client: publicClient,
});

// Get token masks (each token has a unique bitmask)
const usdcMask = await creditManager.read.getTokenMaskOrRevert([usdcAddress]);
const wethMask = await creditManager.read.getTokenMaskOrRevert([wethAddress]);

const calls = [\
  // Set hints at the start of multicall\
  {\
    target: creditFacadeAddress,\
    callData: encodeFunctionData({\
      abi: iCreditFacadeV300MulticallAbi,\
      functionName: 'setFullCheckParams',\
      args: [\
        [usdcMask, wethMask],  // Check these tokens first\
        10000,                  // minHealthFactor: 1.0 (10000 bps)\
      ],\
    }),\
  },\
\
  // Rest of your multicall\
  service.prepareAddCollateral(usdcAddress, amount),\
  // ...\
];
```

### [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/collateral-check-params\#setting-higher-min-health-factor)    Setting Higher Min Health Factor

Require account to maintain at least 1.2 HF:

Copy

```
const MIN_HF_120 = 12000; // 1.2 in basis points

const calls = [\
  {\
    target: creditFacadeAddress,\
    callData: encodeFunctionData({\
      abi: iCreditFacadeV300MulticallAbi,\
      functionName: 'setFullCheckParams',\
      args: [\
        [],      // No hints\
        MIN_HF_120,\
      ],\
    }),\
  },\
  // Operations...\
];
```

### [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/collateral-check-params\#complete-example-gas-optimized-multicall)    Complete Example: Gas-Optimized Multicall

Copy

```
import { encodeFunctionData, getContract } from 'viem';
import {
  GearboxSDK,
  createCreditAccountService,
  iCreditFacadeV300MulticallAbi,
  creditManagerAbi,
} from '@gearbox-protocol/sdk';

const sdk = await GearboxSDK.attach({ client, marketConfigurators: [] });
const service = createCreditAccountService(sdk, 310);
const market = sdk.marketRegister.findByCreditManager(cmAddress);

const creditManager = getContract({
  address: market.creditManager.address,
  abi: creditManagerAbi,
  client: publicClient,
});

// Get masks for tokens that will cover the debt
const usdcMask = await creditManager.read.getTokenMaskOrRevert([usdcAddress]);

const calls = [\
  // Hints first - USDC will cover most of debt\
  {\
    target: market.creditFacade.address,\
    callData: encodeFunctionData({\
      abi: iCreditFacadeV300MulticallAbi,\
      functionName: 'setFullCheckParams',\
      args: [\
        [usdcMask],  // USDC covers debt, check it first\
        10500,       // Require 1.05 HF minimum\
      ],\
    }),\
  },\
\
  service.prepareAddCollateral(usdcAddress, 100_000n * 10n ** 6n),\
  service.prepareIncreaseDebt(200_000n * 10n ** 6n),\
\
  // Swap some USDC to WETH\
  {\
    target: uniswapAdapter,\
    callData: encodeSwap(/* ... */),\
  },\
];
```

## [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/collateral-check-params\#gotchas)    Gotchas

### [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/collateral-check-params\#masks-not-addresses)    Masks, Not Addresses

The hints array takes token **masks**, not addresses:

Copy

```
// WRONG - passing addresses
args: [[usdcAddress, wethAddress], 10000]

// CORRECT - passing masks
const usdcMask = await creditManager.read.getTokenMaskOrRevert([usdcAddress]);
args: [[usdcMask], 10000]
```

### [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/collateral-check-params\#hints-are-optimization-not-guarantee)    Hints Are Optimization, Not Guarantee

The check still validates ALL enabled tokens - hints just change the order. If hints don't cover the debt, it continues with remaining tokens.

Copy

```
// If USDC hint doesn't cover debt, WETH and other tokens are still checked
// Hints just potentially skip some oracle calls
```

### [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/collateral-check-params\#min-health-factor-must-be-greater-than-10000)    Min Health Factor Must Be >= 10000

You cannot set a health factor below 1.0:

Copy

```
// WRONG - less than 10000 reverts
args: [[], 9500]  // Reverts!

// CORRECT - must be >= 10000
args: [[], 10000]  // Exactly 1.0
args: [[], 11000]  // 1.1
```

### [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/collateral-check-params\#hints-dont-help-small-accounts)    Hints Don't Help Small Accounts

For accounts with few enabled tokens (< 5), hints add gas overhead without saving much. Only use for accounts with many tokens.

### [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/collateral-check-params\#order-matters-in-hints-array)    Order Matters in Hints Array

Tokens are checked in the order you provide:

Copy

```
// Check WETH first, then USDC
args: [[wethMask, usdcMask], 10000]

// Check USDC first, then WETH
args: [[usdcMask, wethMask], 10000]
```

Put your highest-value collateral first for best gas savings.

### [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/collateral-check-params\#each-check-calls-oracle-once)    Each Check Calls Oracle Once

Without hints, the check iterates through all enabled tokens by mask order until TWV >= debt. With hints:

1. Check hinted tokens first

2. If TWV >= debt, stop early

3. If not, continue with remaining tokens


Best case: hints cover debt, skip other oracle calls. Worst case: hints don't help, all tokens checked anyway.

### [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/collateral-check-params\#params-reset-after-multicall)    Params Reset After Multicall

`setFullCheckParams` only affects the current multicall's final check. Next multicall uses defaults again.

### [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/collateral-check-params\#computing-token-masks)    Computing Token Masks

Token masks are powers of 2, assigned sequentially when tokens are added to the Credit Manager:

Copy

```
// First token: mask = 1 (2^0)
// Second token: mask = 2 (2^1)
// Third token: mask = 4 (2^2)
// etc.

// Always use getTokenMaskOrRevert to get the correct mask
const mask = await creditManager.read.getTokenMaskOrRevert([tokenAddress]);
```

### [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/collateral-check-params\#can-combine-with-other-params)    Can Combine with Other Params

Use hints for gas optimization AND min HF for risk management:

Copy

```
args: [\
  [primaryCollateralMask, secondaryCollateralMask],  // Gas optimization\
  11000,  // Risk management: require 1.1 HF\
]
```

## [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/collateral-check-params\#see-also)    See Also

- [Enabling/Disabling Tokens](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/enabling-disabling-tokens) \- Affects which tokens are checked

- [Price Updates](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/updating-price-feeds) \- Oracle calls that hints can skip

- [Debt Management](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/debt-management) \- Debt determines what TWV must cover


[PreviousUpdating Price Feedschevron-left](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/updating-price-feeds) [NextRevoke Allowanceschevron-right](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/revoke-allowances)

Last updated 2 months ago