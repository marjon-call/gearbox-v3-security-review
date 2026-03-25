---
source: https://docs.gearbox.finance/dev/solidity-guide/use-cases/protocol-integration
crawled_at: 2026-03-25T13:58:21.096792
---

Build smart contracts that compose with Gearbox Credit Accounts.

## [hashtag](https://docs.gearbox.finance/dev/solidity-guide/use-cases/protocol-integration\#overview)    Overview

Protocol integration means building contracts that:

- Call Gearbox Credit Accounts from external contracts

- Create automated strategies using multicalls

- Compose Gearbox with your own protocol logic


Unlike adapters (which are called BY Credit Accounts), protocol integrations CALL Credit Accounts from outside.

## [hashtag](https://docs.gearbox.finance/dev/solidity-guide/use-cases/protocol-integration\#architecture)    Architecture

Copy

```
Your Contract -> CreditFacade -> Credit Account -> Adapters -> DeFi Protocols
                      |
                      +-> Multicall execution
                      +-> Collateral checks
                      +-> Access control
```

## [hashtag](https://docs.gearbox.finance/dev/solidity-guide/use-cases/protocol-integration\#basic-integration-pattern)    Basic Integration Pattern

### [hashtag](https://docs.gearbox.finance/dev/solidity-guide/use-cases/protocol-integration\#id-1.-find-the-right-market)    1\. Find the Right Market

Copy

```
import {IAddressProviderV3} from "@gearbox-protocol/core-v3/contracts/interfaces/IAddressProviderV3.sol";
import {IContractsRegister} from "@gearbox-protocol/core-v3/contracts/interfaces/IContractsRegister.sol";
import {ICreditFacadeV3} from "@gearbox-protocol/core-v3/contracts/interfaces/ICreditFacadeV3.sol";

contract MyStrategy {
    IAddressProviderV3 public constant ADDRESS_PROVIDER =
        IAddressProviderV3(0x9ea7b04Da02a5373317D745c1571c84aaD03321D);

    ICreditFacadeV3 public creditFacade;
    address public creditManager;

    function initialize(address _creditManager) external {
        creditManager = _creditManager;

        // Get CreditFacade from CreditManager
        creditFacade = ICreditFacadeV3(
            ICreditManagerV3(_creditManager).creditFacade()
        );
    }
}
```

### [hashtag](https://docs.gearbox.finance/dev/solidity-guide/use-cases/protocol-integration\#id-2.-build-and-execute-multicalls)    2\. Build and Execute Multicalls

Copy

```
import {ICreditFacadeV3Multicall} from "@gearbox-protocol/core-v3/contracts/interfaces/ICreditFacadeV3Multicall.sol";
import {MultiCall} from "@gearbox-protocol/core-v3/contracts/interfaces/ICreditFacadeV3.sol";

function depositToStrategy(
    address creditAccount,
    address token,
    uint256 amount
) external {
    MultiCall[] memory calls = new MultiCall[](1);

    calls[0] = MultiCall({
        target: address(creditFacade),
        callData: abi.encodeCall(
            ICreditFacadeV3Multicall.addCollateral,
            (token, amount)
        )
    });

    // Caller must approve creditManager first
    creditFacade.multicall(creditAccount, calls);
}
```

## [hashtag](https://docs.gearbox.finance/dev/solidity-guide/use-cases/protocol-integration\#common-integration-patterns)    Common Integration Patterns

### [hashtag](https://docs.gearbox.finance/dev/solidity-guide/use-cases/protocol-integration\#automated-strategy-contract)    Automated Strategy Contract

A contract that executes predefined strategies:

Copy

```
// SPDX-License-Identifier: GPL-2.0-or-later
pragma solidity ^0.8.17;

import {ICreditFacadeV3} from "@gearbox-protocol/core-v3/contracts/interfaces/ICreditFacadeV3.sol";
import {ICreditFacadeV3Multicall} from "@gearbox-protocol/core-v3/contracts/interfaces/ICreditFacadeV3Multicall.sol";
import {ICreditManagerV3} from "@gearbox-protocol/core-v3/contracts/interfaces/ICreditManagerV3.sol";
import {MultiCall} from "@gearbox-protocol/core-v3/contracts/interfaces/ICreditFacadeV3.sol";
import {IUniswapV3Adapter} from "@gearbox-protocol/integrations-v3/contracts/interfaces/uniswap/IUniswapV3Adapter.sol";
import {ISwapRouter} from "@uniswap/v3-periphery/contracts/interfaces/ISwapRouter.sol";
import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract LeveragedYieldStrategy {
    ICreditFacadeV3 public immutable creditFacade;
    ICreditManagerV3 public immutable creditManager;

    address public immutable underlying;
    address public immutable targetAsset;
    address public immutable uniswapAdapter;
    address public immutable yieldAdapter;

    constructor(
        address _creditManager,
        address _targetAsset,
        address _yieldVault
    ) {
        creditManager = ICreditManagerV3(_creditManager);
        creditFacade = ICreditFacadeV3(creditManager.creditFacade());

        underlying = creditManager.underlying();
        targetAsset = _targetAsset;

        // Find adapters
        uniswapAdapter = creditManager.contractToAdapter(
            0xE592427A0AEce92De3Edee1F18E0157C05861564 // Uniswap V3 Router
        );
        yieldAdapter = creditManager.contractToAdapter(_yieldVault);

        require(uniswapAdapter != address(0), "Uniswap adapter not found");
        require(yieldAdapter != address(0), "Yield adapter not found");
    }

    /// @notice Open leveraged yield position
    /// @param collateralAmount Initial collateral
    /// @param leverage Leverage multiplier (e.g., 4 for 4x)
    /// @param minYieldTokens Minimum yield tokens to receive
    function openPosition(
        uint256 collateralAmount,
        uint256 leverage,
        uint256 minYieldTokens
    ) external returns (address creditAccount) {
        require(leverage >= 1 && leverage <= 10, "Invalid leverage");

        uint256 borrowAmount = collateralAmount * (leverage - 1);

        MultiCall[] memory calls = new MultiCall[](4);

        // 1. Add collateral
        calls[0] = MultiCall({
            target: address(creditFacade),
            callData: abi.encodeCall(
                ICreditFacadeV3Multicall.addCollateral,
                (underlying, collateralAmount)
            )
        });

        // 2. Borrow
        calls[1] = MultiCall({
            target: address(creditFacade),
            callData: abi.encodeCall(
                ICreditFacadeV3Multicall.increaseDebt,
                (borrowAmount)
            )
        });

        // 3. Swap to target asset
        uint256 totalAmount = collateralAmount + borrowAmount;
        ISwapRouter.ExactInputSingleParams memory swapParams = ISwapRouter.ExactInputSingleParams({
            tokenIn: underlying,
            tokenOut: targetAsset,
            fee: 500,
            recipient: address(0),
            deadline: block.timestamp + 3600,
            amountIn: totalAmount,
            amountOutMinimum: 0, // Using yield token check instead
            sqrtPriceLimitX96: 0
        });

        calls[2] = MultiCall({
            target: uniswapAdapter,
            callData: abi.encodeCall(
                IUniswapV3Adapter.exactInputSingle,
                (swapParams)
            )
        });

        // 4. Deposit to yield vault using diff pattern
        calls[3] = MultiCall({
            target: yieldAdapter,
            callData: abi.encodeCall(
                IYearnV2Adapter.depositDiff,
                (1) // Leave 1 wei
            )
        });

        // Approve and open
        IERC20(underlying).transferFrom(msg.sender, address(this), collateralAmount);
        IERC20(underlying).approve(address(creditManager), collateralAmount);

        creditAccount = creditFacade.openCreditAccount(msg.sender, calls, 0);
    }
}
```

### [hashtag](https://docs.gearbox.finance/dev/solidity-guide/use-cases/protocol-integration\#strategy-with-price-updates)    Strategy with Price Updates

When using Pyth or Redstone oracles, your contract must accept and forward price data:

Copy

```
/// @notice Execute strategy with price updates
/// @param creditAccount Target Credit Account
/// @param priceUpdates Array of (token, reserve, data) for on-demand oracles
/// @param strategyParams Your strategy-specific parameters
function executeWithPriceUpdates(
    address creditAccount,
    bytes[] calldata priceUpdates,
    StrategyParams calldata strategyParams
) external {
    uint256 numUpdates = priceUpdates.length;

    // Build calls with price updates first
    MultiCall[] memory calls = new MultiCall[](numUpdates + strategyParams.numCalls);

    // Add all price updates at the beginning
    for (uint256 i = 0; i < numUpdates; i++) {
        (address token, bool reserve, bytes memory data) =
            abi.decode(priceUpdates[i], (address, bool, bytes));

        calls[i] = MultiCall({
            target: address(creditFacade),
            callData: abi.encodeCall(
                ICreditFacadeV3Multicall.onDemandPriceUpdate,
                (token, reserve, data)
            )
        });
    }

    // Add strategy calls after price updates
    _buildStrategyCalls(calls, numUpdates, strategyParams);

    creditFacade.multicall(creditAccount, calls);
}
```

### [hashtag](https://docs.gearbox.finance/dev/solidity-guide/use-cases/protocol-integration\#keeper-bot-integration)    Keeper/Bot Integration

For automated position management:

Copy

```
contract PositionKeeper {
    ICreditFacadeV3 public immutable creditFacade;
    address public keeper;

    mapping(address => bool) public managedAccounts;

    modifier onlyKeeper() {
        require(msg.sender == keeper, "Not keeper");
        _;
    }

    /// @notice Rebalance position when health factor is low
    function rebalance(
        address creditAccount,
        address tokenToSell,
        uint256 sellAmount,
        uint256 minRepay
    ) external onlyKeeper {
        require(managedAccounts[creditAccount], "Not managed");

        MultiCall[] memory calls = new MultiCall[](2);

        // 1. Swap collateral for underlying
        calls[0] = MultiCall({
            target: uniswapAdapter,
            callData: abi.encodeCall(
                IUniswapV3Adapter.exactInputSingle,
                (swapParams)
            )
        });

        // 2. Repay debt using diff pattern
        calls[1] = MultiCall({
            target: address(creditFacade),
            callData: abi.encodeCall(
                ICreditFacadeV3Multicall.decreaseDebt,
                (minRepay)
            )
        });

        // Execute as bot (requires bot permissions on account)
        creditFacade.botMulticall(creditAccount, calls);
    }
}
```

## [hashtag](https://docs.gearbox.finance/dev/solidity-guide/use-cases/protocol-integration\#access-control-considerations)    Access Control Considerations

### [hashtag](https://docs.gearbox.finance/dev/solidity-guide/use-cases/protocol-integration\#account-ownership)    Account Ownership

Only the account owner (or approved bots) can execute multicalls:

Copy

```
// This will revert if msg.sender is not account owner
creditFacade.multicall(creditAccount, calls);

// For keeper/bot access, the owner must grant permissions first
// This is done via setBotPermissions in a multicall
```

### [hashtag](https://docs.gearbox.finance/dev/solidity-guide/use-cases/protocol-integration\#bot-permissions)    Bot Permissions

To allow external contracts to manage accounts:

Copy

```
// Owner grants bot permissions
MultiCall[] memory calls = new MultiCall[](1);
calls[0] = MultiCall({
    target: address(creditFacade),
    callData: abi.encodeCall(
        ICreditFacadeV3Multicall.setBotPermissions,
        (
            botAddress,
            uint192(1 << 0 | 1 << 1) // Permission flags for allowed operations
        )
    )
});

creditFacade.multicall(creditAccount, calls);
```

Then the bot can use `botMulticall`:

Copy

```
// Bot executes with limited permissions
creditFacade.botMulticall(creditAccount, calls);
```

## [hashtag](https://docs.gearbox.finance/dev/solidity-guide/use-cases/protocol-integration\#error-handling)    Error Handling

### [hashtag](https://docs.gearbox.finance/dev/solidity-guide/use-cases/protocol-integration\#reading-account-state-before-operations)    Reading Account State Before Operations

Copy

```
function getAccountHealth(address creditAccount) external view returns (uint256) {
    (
        uint256 debt,
        uint256 cumulativeIndexLastUpdate,
        uint128 cumulativeQuotaInterest,
        uint128 quotaFees,
        uint256 enabledTokensMask,
        uint16 flags,
        uint64 lastDebtUpdate,
        address borrower
    ) = creditManager.creditAccountInfo(creditAccount);

    // Calculate health factor using collateral values
    // ...
}
```

### [hashtag](https://docs.gearbox.finance/dev/solidity-guide/use-cases/protocol-integration\#handling-reverts)    Handling Reverts

Copy

```
function safeExecute(
    address creditAccount,
    MultiCall[] memory calls
) external returns (bool success) {
    try creditFacade.multicall(creditAccount, calls) {
        success = true;
    } catch Error(string memory reason) {
        emit ExecutionFailed(creditAccount, reason);
        success = false;
    }
}
```

## [hashtag](https://docs.gearbox.finance/dev/solidity-guide/use-cases/protocol-integration\#gas-optimization)    Gas Optimization

### [hashtag](https://docs.gearbox.finance/dev/solidity-guide/use-cases/protocol-integration\#use-collateral-hints)    Use Collateral Hints

For accounts with many tokens, provide hints to reduce oracle calls:

Copy

```
// Get token masks for primary collateral
uint256 usdcMask = creditManager.getTokenMaskOrRevert(usdc);
uint256 wethMask = creditManager.getTokenMaskOrRevert(weth);

uint256[] memory hints = new uint256[](2);
hints[0] = usdcMask;
hints[1] = wethMask;

// Add setFullCheckParams as first non-price-update call
calls[0] = MultiCall({
    target: address(creditFacade),
    callData: abi.encodeCall(
        ICreditFacadeV3Multicall.setFullCheckParams,
        (hints, 10000) // 1.0 min health factor
    )
});
```

### [hashtag](https://docs.gearbox.finance/dev/solidity-guide/use-cases/protocol-integration\#batch-operations)    Batch Operations

Combine related operations in single multicalls rather than multiple transactions:

Copy

```
// GOOD - single multicall
MultiCall[] memory calls = new MultiCall[](4);
calls[0] = addCollateralCall;
calls[1] = borrowCall;
calls[2] = swapCall;
calls[3] = depositCall;
creditFacade.multicall(account, calls);

// BAD - multiple transactions (more gas, atomicity issues)
creditFacade.multicall(account, [addCollateralCall]);
creditFacade.multicall(account, [borrowCall]);
creditFacade.multicall(account, [swapCall]);
```

## [hashtag](https://docs.gearbox.finance/dev/solidity-guide/use-cases/protocol-integration\#testing)    Testing

### [hashtag](https://docs.gearbox.finance/dev/solidity-guide/use-cases/protocol-integration\#foundry-setup)    Foundry Setup

Copy

```
import {Test} from "forge-std/Test.sol";

contract StrategyTest is Test {
    LeveragedYieldStrategy strategy;
    address user = address(0x1);

    function setUp() public {
        // Fork mainnet
        vm.createSelectFork("mainnet");

        // Deploy strategy
        strategy = new LeveragedYieldStrategy(
            CREDIT_MANAGER,
            TARGET_ASSET,
            YIELD_VAULT
        );
    }

    function test_openPosition() public {
        // Setup
        deal(USDC, user, 10_000e6);
        vm.startPrank(user);
        IERC20(USDC).approve(address(strategy), 10_000e6);

        // Execute
        address account = strategy.openPosition(10_000e6, 4, 0);

        // Verify
        assertTrue(account != address(0));
        assertGt(IERC20(YIELD_TOKEN).balanceOf(account), 0);
        vm.stopPrank();
    }
}
```

## [hashtag](https://docs.gearbox.finance/dev/solidity-guide/use-cases/protocol-integration\#security-considerations)    Security Considerations

1. **Reentrancy** \- Multicalls are atomic, but be careful with callbacks

2. **Slippage** \- Always use `storeExpectedBalances`/`compareBalances` for swaps

3. **Access control** \- Verify account ownership before operations

4. **Oracle manipulation** \- Use safe pricing for withdrawals

5. **Flash loan attacks** \- Consider same-block restrictions on debt changes


## [hashtag](https://docs.gearbox.finance/dev/solidity-guide/use-cases/protocol-integration\#related)    Related

- [Multicalls](https://docs.gearbox.finance/dev/solidity-guide/multicalls) \- Core encoding patterns

- [Making External Calls](https://docs.gearbox.finance/dev/solidity-guide/multicalls/multicalls/making-external-calls) \- Using adapters

- [Controlling Slippage](https://docs.gearbox.finance/dev/solidity-guide/multicalls/multicalls/controlling-slippage) \- Protecting operations

- [Adapter Development](https://docs.gearbox.finance/dev/solidity-guide/use-cases/adapter-development) \- Building adapters


[PreviousAdapter Developmentchevron-left](https://docs.gearbox.finance/dev/solidity-guide/use-cases/adapter-development) [NextCore Extensionchevron-right](https://docs.gearbox.finance/dev/solidity-guide/use-cases/core-extension)

Last updated 1 month ago