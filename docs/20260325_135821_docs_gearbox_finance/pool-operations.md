---
source: https://docs.gearbox.finance/dev/solidity-guide/pool-operations
crawled_at: 2026-03-25T13:58:21.096016
---

Interact with Gearbox pools directly from Solidity. Pools are ERC-4626 compliant vaults.

> For SDK data reading, see [Reading Data](https://docs.gearbox.finance/dev/sdk-guide-typescript/reading-data).

## [hashtag](https://docs.gearbox.finance/dev/solidity-guide/pool-operations\#ipoolv3)    IPoolV3

Copy

```
import {IPoolV3} from "@gearbox-protocol/core-v3/contracts/interfaces/IPoolV3.sol";

IPoolV3 pool = IPoolV3(poolAddress);
```

## [hashtag](https://docs.gearbox.finance/dev/solidity-guide/pool-operations\#erc-4626-standard-functions)    ERC-4626 Standard Functions

Gearbox pools implement the full ERC-4626 tokenized vault standard:

### [hashtag](https://docs.gearbox.finance/dev/solidity-guide/pool-operations\#deposit)    Deposit

Deposit underlying assets and receive diesel tokens (shares):

Copy

```
function deposit(uint256 assets, address receiver) external returns (uint256 shares);
```

**Example:**

Copy

```
// Approve underlying first
IERC20(underlying).approve(address(pool), assets);

// Deposit and receive shares
uint256 shares = pool.deposit(assets, msg.sender);

// Preview how many shares you'd receive
uint256 expectedShares = pool.previewDeposit(assets);
```

### [hashtag](https://docs.gearbox.finance/dev/solidity-guide/pool-operations\#deposit-with-referral)    Deposit with Referral

Track referrals on-chain:

Copy

```
function depositWithReferral(
    uint256 assets,
    address receiver,
    uint256 referralCode
) external returns (uint256 shares);
```

**Example:**

Copy

```
IERC20(underlying).approve(address(pool), assets);
uint256 shares = pool.depositWithReferral(assets, msg.sender, 123);
```

### [hashtag](https://docs.gearbox.finance/dev/solidity-guide/pool-operations\#mint)    Mint

Mint exact shares, depositing required assets:

Copy

```
function mint(uint256 shares, address receiver) external returns (uint256 assets);
```

**Example:**

Copy

```
// Preview required assets
uint256 requiredAssets = pool.previewMint(shares);

// Approve and mint
IERC20(underlying).approve(address(pool), requiredAssets);
uint256 assets = pool.mint(shares, msg.sender);
```

### [hashtag](https://docs.gearbox.finance/dev/solidity-guide/pool-operations\#withdraw)    Withdraw

Withdraw exact assets, burning required shares:

Copy

```
function withdraw(
    uint256 assets,
    address receiver,
    address owner
) external returns (uint256 shares);
```

**Example:**

Copy

```
// Withdraw exact assets
uint256 sharesBurned = pool.withdraw(assets, msg.sender, msg.sender);

// Preview how many shares would be burned
uint256 expectedShares = pool.previewWithdraw(assets);
```

### [hashtag](https://docs.gearbox.finance/dev/solidity-guide/pool-operations\#redeem)    Redeem

Burn exact shares, receiving assets:

Copy

```
function redeem(
    uint256 shares,
    address receiver,
    address owner
) external returns (uint256 assets);
```

**Example:**

Copy

```
// Redeem shares for underlying
uint256 assets = pool.redeem(shares, msg.sender, msg.sender);

// Preview how many assets you'd receive
uint256 expectedAssets = pool.previewRedeem(shares);
```

## [hashtag](https://docs.gearbox.finance/dev/solidity-guide/pool-operations\#gearbox-extensions)    Gearbox Extensions

### [hashtag](https://docs.gearbox.finance/dev/solidity-guide/pool-operations\#diesel-rate-share-price)    Diesel Rate (Share Price)

Copy

```
// Get current share price (in RAY - 27 decimals)
uint256 rate = pool.dieselRate();

// 1 diesel token = rate / 10^27 underlying tokens
```

### [hashtag](https://docs.gearbox.finance/dev/solidity-guide/pool-operations\#interest-rates)    Interest Rates

Copy

```
// Annual supply rate for lenders (RAY)
uint256 supplyRate = pool.supplyRate();

// Annual borrow rate for Credit Accounts (RAY)
uint256 borrowRate = pool.baseInterestRate();

// Convert to percentage
uint256 supplyAPY = supplyRate * 10000 / 10**27; // basis points
```

### [hashtag](https://docs.gearbox.finance/dev/solidity-guide/pool-operations\#liquidity-state)    Liquidity State

Copy

```
// Total assets in pool
uint256 totalAssets = pool.totalAssets();

// Available for borrowing
uint256 available = pool.availableLiquidity();

// Total supply of diesel tokens
uint256 totalSupply = pool.totalSupply();

// Calculate utilization
uint256 utilization = ((totalAssets - available) * 10000) / totalAssets; // basis points
```

### [hashtag](https://docs.gearbox.finance/dev/solidity-guide/pool-operations\#underlying-asset)    Underlying Asset

Copy

```
// Get underlying token address
address underlying = pool.asset();

// Pool decimals (matches underlying)
uint8 decimals = pool.decimals();

// Pool name and symbol (e.g., "diesel USDC", "dUSDC")
string memory name = pool.name();
string memory symbol = pool.symbol();
```

### [hashtag](https://docs.gearbox.finance/dev/solidity-guide/pool-operations\#maximum-operations)    Maximum Operations

Copy

```
// Maximum depositable assets
uint256 maxDeposit = pool.maxDeposit(receiver);

// Maximum mintable shares
uint256 maxMint = pool.maxMint(receiver);

// Maximum withdrawable assets
uint256 maxWithdraw = pool.maxWithdraw(owner);

// Maximum redeemable shares
uint256 maxRedeem = pool.maxRedeem(owner);
```

## [hashtag](https://docs.gearbox.finance/dev/solidity-guide/pool-operations\#credit-manager-interaction)    Credit Manager Interaction

Only whitelisted Credit Managers can borrow. Regular users cannot call these:

Copy

```
// Credit Manager borrows from pool (CM-only)
function lendCreditAccount(uint256 borrowedAmount, address creditAccount) external;

// Credit Manager repays to pool (CM-only)
function repayCreditAccount(uint256 repaidAmount, uint256 profit, uint256 loss) external;
```

## [hashtag](https://docs.gearbox.finance/dev/solidity-guide/pool-operations\#related-contracts)    Related Contracts

### [hashtag](https://docs.gearbox.finance/dev/solidity-guide/pool-operations\#quota-keeper)    Quota Keeper

Copy

```
// Get quota keeper address
address quotaKeeper = pool.poolQuotaKeeper();

// Query quota parameters
IPoolQuotaKeeperV3 qk = IPoolQuotaKeeperV3(quotaKeeper);
(uint16 rate, , , uint96 totalQuoted, uint96 limit, bool isActive) =
    qk.getTokenQuotaParams(tokenAddress);
```

### [hashtag](https://docs.gearbox.finance/dev/solidity-guide/pool-operations\#interest-rate-model)    Interest Rate Model

Copy

```
// Get IRM address
address irm = pool.interestRateModel();

// Query model parameters
ILinearInterestRateModelV3 model = ILinearInterestRateModelV3(irm);
(uint16 U1, uint16 U2, uint16 Rbase, uint16 Rslope1, uint16 Rslope2, uint16 Rslope3) =
    model.getModelParameters();
```

## [hashtag](https://docs.gearbox.finance/dev/solidity-guide/pool-operations\#complete-example)    Complete Example

Copy

```
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

import {IPoolV3} from "@gearbox-protocol/core-v3/contracts/interfaces/IPoolV3.sol";
import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract PoolInteraction {
    IPoolV3 public immutable pool;
    address public immutable underlying;

    constructor(address _pool) {
        pool = IPoolV3(_pool);
        underlying = pool.asset();
    }

    function depositAndGetState(uint256 amount) external returns (
        uint256 shares,
        uint256 supplyAPY,
        uint256 utilization
    ) {
        // Transfer underlying from user
        IERC20(underlying).transferFrom(msg.sender, address(this), amount);

        // Approve and deposit
        IERC20(underlying).approve(address(pool), amount);
        shares = pool.deposit(amount, msg.sender);

        // Read state
        uint256 supplyRate = pool.supplyRate();
        supplyAPY = supplyRate * 10000 / 10**27; // basis points

        uint256 totalAssets = pool.totalAssets();
        uint256 available = pool.availableLiquidity();
        utilization = ((totalAssets - available) * 10000) / totalAssets;
    }

    function redeemAll(address owner) external returns (uint256 assets) {
        uint256 shares = pool.balanceOf(owner);
        require(shares > 0, "No shares");

        // Transfer shares from owner
        IERC20(address(pool)).transferFrom(owner, address(this), shares);

        // Redeem
        assets = pool.redeem(shares, owner, address(this));
    }
}
```

For architectural background, see [Pool Architecture](https://docs.gearbox.finance/dev/concepts/pools).

[PreviousRevoke Allowanceschevron-left](https://docs.gearbox.finance/dev/solidity-guide/multicalls/multicalls/revoke-allowances) [NextUse Caseschevron-right](https://docs.gearbox.finance/dev/solidity-guide/use-cases)

Last updated 2 months ago