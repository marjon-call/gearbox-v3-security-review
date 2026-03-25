---
source: https://docs.gearbox.finance/dev/solidity-guide/multicalls/multicalls/withdrawing-collateral
crawled_at: 2026-03-25T13:58:21.094892
---

Remove tokens from a Credit Account to an external address.

> For SDK implementation, see [Withdrawing Collateral](https://docs.gearbox.finance/dev/sdk-guide-typescript/multicalls/multicalls/withdrawing-collateral).

## [hashtag](https://docs.gearbox.finance/dev/solidity-guide/multicalls/multicalls/withdrawing-collateral\#why)    Why

You need to withdraw collateral when:

- **Taking profits** \- Remove excess collateral while maintaining healthy position

- **Rebalancing** \- Move funds between accounts or protocols

- **Closing account** \- Extract all remaining tokens before closing


Withdrawing collateral decreases your account's total weighted value (TWV), which lowers the health factor.

## [hashtag](https://docs.gearbox.finance/dev/solidity-guide/multicalls/multicalls/withdrawing-collateral\#what)    What

`withdrawCollateral` transfers tokens from the Credit Account to a specified recipient. On execution:

1. Tokens are transferred from the Credit Account to the recipient

2. If withdrawing the full balance, the token may be disabled as collateral

3. Safe pricing is activated for the collateral check (uses min of main and reserve price feeds)


**Important:** Withdrawals trigger stricter collateral checks using safe prices, so ensure sufficient buffer above the liquidation threshold.

## [hashtag](https://docs.gearbox.finance/dev/solidity-guide/multicalls/multicalls/withdrawing-collateral\#how)    How

Copy

```
import {ICreditFacadeV3Multicall} from "@gearbox-protocol/core-v3/contracts/interfaces/ICreditFacadeV3Multicall.sol";
import {MultiCall} from "@gearbox-protocol/core-v3/contracts/interfaces/ICreditFacadeV3.sol";

address creditFacade;
address usdc;
address creditAccount;
address recipient;

MultiCall[] memory calls = new MultiCall[](1);

// Withdraw 5,000 USDC
calls[0] = MultiCall({
    target: creditFacade,
    callData: abi.encodeCall(
        ICreditFacadeV3Multicall.withdrawCollateral,
        (usdc, 5_000 * 10**6, recipient)
    )
});

ICreditFacadeV3(creditFacade).multicall(creditAccount, calls);
```

### [hashtag](https://docs.gearbox.finance/dev/solidity-guide/multicalls/multicalls/withdrawing-collateral\#withdraw-full-balance)    Withdraw Full Balance

Use `type(uint256).max` to withdraw the entire token balance:

Copy

```
// Withdraw all USDC from the account
calls[0] = MultiCall({
    target: creditFacade,
    callData: abi.encodeCall(
        ICreditFacadeV3Multicall.withdrawCollateral,
        (usdc, type(uint256).max, recipient)
    )
});
```

### [hashtag](https://docs.gearbox.finance/dev/solidity-guide/multicalls/multicalls/withdrawing-collateral\#withdraw-during-closure)    Withdraw During Closure

When closing an account, you can withdraw all tokens to yourself:

Copy

```
MultiCall[] memory calls = new MultiCall[](2);

// Repay all debt first
calls[0] = MultiCall({
    target: creditFacade,
    callData: abi.encodeCall(
        ICreditFacadeV3Multicall.decreaseDebt,
        (type(uint256).max)
    )
});

// Withdraw all collateral
calls[1] = MultiCall({
    target: creditFacade,
    callData: abi.encodeCall(
        ICreditFacadeV3Multicall.withdrawCollateral,
        (token, type(uint256).max, recipient)
    )
});

ICreditFacadeV3(creditFacade).closeCreditAccount(creditAccount, calls);
```

## [hashtag](https://docs.gearbox.finance/dev/solidity-guide/multicalls/multicalls/withdrawing-collateral\#gotchas)    Gotchas

### [hashtag](https://docs.gearbox.finance/dev/solidity-guide/multicalls/multicalls/withdrawing-collateral\#safe-prices-are-used)    Safe Prices Are Used

After withdrawal, collateral checks use safe pricing (minimum of main and reserve feeds). This means:

- Your effective collateral value may be lower than expected

- Maintain buffer above liquidation threshold

- Check safe prices before withdrawing large amounts


### [hashtag](https://docs.gearbox.finance/dev/solidity-guide/multicalls/multicalls/withdrawing-collateral\#forbidden-tokens-block-withdrawal)    Forbidden Tokens Block Withdrawal

If any forbidden token is enabled as collateral on the account, withdrawals are blocked in multicalls:

Copy

```
// This will revert if the account has forbidden tokens enabled
ICreditFacadeV3(creditFacade).multicall(creditAccount, withdrawCalls);
```

Solution: First swap forbidden tokens to allowed ones, then withdraw.

### [hashtag](https://docs.gearbox.finance/dev/solidity-guide/multicalls/multicalls/withdrawing-collateral\#phantom-token-unwrapping)    Phantom Token Unwrapping

If the token being withdrawn is a phantom token (e.g., staked position token), it's automatically unwrapped:

1. Phantom token is withdrawn from the vault/pool

2. The underlying deposited token is sent to the recipient

3. No slippage protection - assumed to happen at non-manipulatable rate


### [hashtag](https://docs.gearbox.finance/dev/solidity-guide/multicalls/multicalls/withdrawing-collateral\#dust-handling)    Dust Handling

For clean account closure, use `type(uint256).max` to handle dust amounts:

Copy

```
// This handles any remaining wei
callData: abi.encodeCall(
    ICreditFacadeV3Multicall.withdrawCollateral,
    (token, type(uint256).max, recipient)
)
```

### [hashtag](https://docs.gearbox.finance/dev/solidity-guide/multicalls/multicalls/withdrawing-collateral\#recipient-validation)    Recipient Validation

The recipient address must be a valid address. Common patterns:

Copy

```
// Withdraw to account owner
withdrawCollateral(token, amount, owner);

// Withdraw to another protocol/contract
withdrawCollateral(token, amount, anotherContract);

// NEVER use address(0) - tokens will be lost!
```

## [hashtag](https://docs.gearbox.finance/dev/solidity-guide/multicalls/multicalls/withdrawing-collateral\#see-also)    See Also

- [Adding Collateral](https://docs.gearbox.finance/dev/solidity-guide/multicalls/multicalls/adding-collateral) \- The reverse operation

- [Debt Management](https://docs.gearbox.finance/dev/solidity-guide/multicalls/multicalls/debt-management) \- Repay debt before large withdrawals

- [Enabling/Disabling Tokens](https://docs.gearbox.finance/dev/solidity-guide/multicalls/multicalls/enabling-disabling-tokens) \- Token state management


[PreviousUpdating Quotaschevron-left](https://docs.gearbox.finance/dev/solidity-guide/multicalls/multicalls/updating-quotas) [NextControlling Slippagechevron-right](https://docs.gearbox.finance/dev/solidity-guide/multicalls/multicalls/controlling-slippage)

Last updated 1 month ago