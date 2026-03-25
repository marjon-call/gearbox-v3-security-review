---
source: https://docs.gearbox.finance/dev/sdk-guide-typescript/reading-data
crawled_at: 2026-03-25T13:58:21.090181
---

Query market state, pool data, and credit account information using the SDK.

> For Solidity pool operations, see [Pool Operations](https://docs.gearbox.finance/dev/solidity-guide/pool-operations).

## [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/reading-data\#market-data-via-marketregister)    Market Data via marketRegister

The `marketRegister` provides cached access to all Gearbox markets:

Copy

```
import { GearboxSDK } from '@gearbox-protocol/sdk';

const sdk = await GearboxSDK.attach({ client, marketConfigurators: [] });

// All markets
const markets = sdk.marketRegister.markets;

// Find specific market
const market = sdk.marketRegister.findByPool(poolAddress);
// or
const market = sdk.marketRegister.findByCreditManager(cmAddress);

// Access market components
console.log(`Pool: ${market.pool.address}`);
console.log(`Available liquidity: ${market.pool.availableLiquidity}`);
console.log(`Diesel rate: ${market.pool.dieselRate}`);
console.log(`Supply rate: ${market.pool.supplyRate}`);
console.log(`Credit managers: ${market.creditManagers.length}`);
```

## [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/reading-data\#pool-state)    Pool State

Access pool data through the market object:

Copy

```
const market = sdk.marketRegister.findByPool(poolAddress);
const pool = market.pool;

// Core metrics
console.log(`Underlying: ${pool.underlying.symbol}`);
console.log(`Total assets: ${pool.totalAssets}`);
console.log(`Available liquidity: ${pool.availableLiquidity}`);

// Interest rates (RAY = 27 decimals)
const RAY = 10n ** 27n;
const supplyAPY = Number(pool.supplyRate * 10000n / RAY) / 100;
const borrowAPR = Number(pool.baseInterestRate * 10000n / RAY) / 100;
console.log(`Supply APY: ${supplyAPY}%`);
console.log(`Borrow APR: ${borrowAPR}%`);

// Share price
const dieselRate = pool.dieselRate;
console.log(`Diesel rate: ${dieselRate}`);
```

## [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/reading-data\#credit-manager-data)    Credit Manager Data

Access credit manager configuration:

Copy

```
const market = sdk.marketRegister.findByCreditManager(cmAddress);

for (const cm of market.creditManagers) {
  console.log(`Credit Manager: ${cm.address}`);
  console.log(`Credit Facade: ${cm.creditFacade}`);

  // Debt limits
  console.log(`Min debt: ${cm.minDebt}`);
  console.log(`Max debt: ${cm.maxDebt}`);

  // Allowed tokens
  for (const token of cm.collateralTokens) {
    console.log(`  ${token.symbol}: LT ${token.liquidationThreshold}`);
  }
}
```

## [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/reading-data\#real-time-data-via-compressors)    Real-Time Data via Compressors

The SDK caches data on initialization. For real-time data, use compressors directly:

Copy

```
import {
  GearboxSDK,
  marketCompressorAbi,
  AP_MARKET_COMPRESSOR,
  VERSION_RANGE_310,
} from '@gearbox-protocol/sdk';

const sdk = await GearboxSDK.attach({ client, marketConfigurators: [] });

// Get compressor address
const [compressor] = sdk.addressProvider.mustGetLatest(
  AP_MARKET_COMPRESSOR,
  VERSION_RANGE_310
);

// Fetch fresh market data
const freshData = await client.readContract({
  address: compressor,
  abi: marketCompressorAbi,
  functionName: 'getMarketData',
  args: [poolAddress],
});

console.log(`Fresh available liquidity: ${freshData.pool.availableLiquidity}`);
```

## [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/reading-data\#filtering-markets)    Filtering Markets

Query markets by criteria:

Copy

```
// All USDC markets
const usdcMarkets = sdk.marketRegister.markets.filter(
  m => m.pool.underlying.symbol === 'USDC'
);

// Markets with high liquidity
const liquidMarkets = sdk.marketRegister.markets.filter(
  m => m.pool.availableLiquidity > 1_000_000n * 10n ** 6n // > 1M
);

// Markets by configurator
const curatedMarkets = sdk.marketRegister.markets.filter(
  m => m.configurator === curatorAddress
);
```

## [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/reading-data\#price-oracle-data)    Price Oracle Data

Access price information through the market:

Copy

```
const market = sdk.marketRegister.findByCreditManager(cmAddress);

// Price oracle address
const priceOracle = market.priceOracle;

// Token prices are available through market data
for (const token of market.tokens) {
  console.log(`${token.symbol}: ${token.price} USD`);
}
```

## [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/reading-data\#complete-example)    Complete Example

Copy

```
import { GearboxSDK } from '@gearbox-protocol/sdk';
import { createPublicClient, http } from 'viem';
import { mainnet } from 'viem/chains';

async function getMarketOverview() {
  const client = createPublicClient({
    chain: mainnet,
    transport: http(),
  });

  const sdk = await GearboxSDK.attach({
    client,
    marketConfigurators: [],
  });

  const RAY = 10n ** 27n;

  for (const market of sdk.marketRegister.markets) {
    const pool = market.pool;

    console.log(`\n=== ${pool.underlying.symbol} Market ===`);
    console.log(`Pool: ${pool.address}`);
    console.log(`Total assets: ${pool.totalAssets}`);
    console.log(`Available: ${pool.availableLiquidity}`);

    const supplyAPY = Number(pool.supplyRate * 10000n / RAY) / 100;
    console.log(`Supply APY: ${supplyAPY.toFixed(2)}%`);

    console.log(`Credit Managers: ${market.creditManagers.length}`);
  }
}

getMarketOverview().catch(console.error);
```

## [hashtag](https://docs.gearbox.finance/dev/sdk-guide-typescript/reading-data\#next-steps)    Next Steps

- [Credit Accounts](https://docs.gearbox.finance/dev/sdk-guide-typescript/credit-accounts) \- Query and manage credit accounts

- [Multicalls](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls) \- Build and execute multicalls


For architectural background, see [Pool Architecture](https://docs.gearbox.finance/dev/concepts/pools).

[PreviousSDK Setupchevron-left](https://docs.gearbox.finance/dev/sdk-guide-typescript/setup) [NextCredit Accountschevron-right](https://docs.gearbox.finance/dev/sdk-guide-typescript/credit-accounts)

Last updated 2 months ago