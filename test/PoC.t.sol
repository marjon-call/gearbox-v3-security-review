// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.17;

import "forge-std/Test.sol";

// ============================================================================
// MINIMAL INTERFACES — Gearbox V3
// ============================================================================

interface IAddressProviderV3 {
    function version() external view returns (uint256);
    function addresses(bytes32 key, uint256 _version) external view returns (address);
    function getAddressOrRevert(bytes32 key, uint256 _version) external view returns (address);
}

interface IPoolV3 {
    function name() external view returns (string memory);
    function symbol() external view returns (string memory);
    function decimals() external view returns (uint8);
    function totalSupply() external view returns (uint256);
    function balanceOf(address account) external view returns (uint256);
    function totalAssets() external view returns (uint256);
    function convertToShares(uint256 assets) external view returns (uint256);
    function convertToAssets(uint256 shares) external view returns (uint256);
    function underlyingToken() external view returns (address);
    function addressProvider() external view returns (address);
    function treasury() external view returns (address);
    function withdrawFee() external view returns (uint16);
    function creditManagers() external view returns (address[] memory);
    function availableLiquidity() external view returns (uint256);
    function expectedLiquidity() external view returns (uint256);
    function totalBorrowed() external view returns (uint256);
    function totalDebtLimit() external view returns (uint256);
    function interestRateModel() external view returns (address);
    function baseInterestRate() external view returns (uint256);
    function supplyRate() external view returns (uint256);
    function baseInterestIndex() external view returns (uint256);
    function poolQuotaKeeper() external view returns (address);
    function quotaRevenue() external view returns (uint256);
    function version() external view returns (uint256);
    function deposit(uint256 assets, address receiver) external returns (uint256 shares);
    function withdraw(uint256 assets, address receiver, address owner) external returns (uint256 shares);
    function redeem(uint256 shares, address receiver, address owner) external returns (uint256 assets);
}

interface ICreditManagerV3 {
    function name() external view returns (string memory);
    function version() external view returns (uint256);
    function pool() external view returns (address);
    function underlying() external view returns (address);
    function creditFacade() external view returns (address);
    function creditConfigurator() external view returns (address);
    function addressProvider() external view returns (address);
    function accountFactory() external view returns (address);
    function priceOracle() external view returns (address);
    function poolQuotaKeeper() external view returns (address);
    function maxEnabledTokens() external view returns (uint8);
    function collateralTokensCount() external view returns (uint8);
    function creditAccountsLen() external view returns (uint256);
    function creditAccounts() external view returns (address[] memory);
    function getTokenMaskOrRevert(address token) external view returns (uint256);
    function getTokenByMask(uint256 tokenMask) external view returns (address);
    function liquidationThresholds(address token) external view returns (uint16);
    function fees() external view returns (
        uint16 feeInterest,
        uint16 feeLiquidation,
        uint16 liquidationDiscount,
        uint16 feeLiquidationExpired,
        uint16 liquidationDiscountExpired
    );
    function adapterToContract(address adapter) external view returns (address);
    function contractToAdapter(address targetContract) external view returns (address);
    function isLiquidatable(address creditAccount, uint16 minHealthFactor) external view returns (bool);
}

interface ICreditFacadeV3 {
    function version() external view returns (uint256);
    function creditManager() external view returns (address);
    function degenNFT() external view returns (address);
    function weth() external view returns (address);
    function botList() external view returns (address);
    function maxDebtPerBlockMultiplier() external view returns (uint8);
    function maxQuotaMultiplier() external view returns (uint256);
    function expirable() external view returns (bool);
    function expirationDate() external view returns (uint40);
    function debtLimits() external view returns (uint128 minDebt, uint128 maxDebt);
    function lossParams() external view returns (uint128 currentCumulativeLoss, uint128 maxCumulativeLoss);
    function forbiddenTokenMask() external view returns (uint256);
}

interface ICreditConfiguratorV3 {
    function version() external view returns (uint256);
    function creditManager() external view returns (address);
    function creditFacade() external view returns (address);
    function addressProvider() external view returns (address);
}

interface IPriceOracleV3 {
    function version() external view returns (uint256);
    function getPrice(address token) external view returns (uint256);
    function getPriceSafe(address token) external view returns (uint256);
    function getPriceRaw(address token, bool reserve) external view returns (uint256);
    function priceFeedParams(address token) external view returns (
        address priceFeed, uint32 stalenessPeriod, bool skipCheck, uint8 decimals, bool trusted
    );
    function priceFeedsRaw(address token, bool reserve) external view returns (address);
}

interface IPoolQuotaKeeperV3 {
    function version() external view returns (uint256);
    function pool() external view returns (address);
    function underlying() external view returns (address);
    function gauge() external view returns (address);
    function quotedTokens() external view returns (address[] memory);
    function creditManagers() external view returns (address[] memory);
    function getQuotaRate(address token) external view returns (uint16);
    function cumulativeIndex(address token) external view returns (uint192);
    function isQuotedToken(address token) external view returns (bool);
    function getTokenQuotaParams(address token) external view returns (
        uint16 rate, uint192 cumulativeIndexLU, uint16 quotaIncreaseFee,
        uint96 totalQuoted, uint96 limit, bool isActive
    );
    function poolQuotaRevenue() external view returns (uint256);
    function lastQuotaRateUpdate() external view returns (uint40);
}

interface IGaugeV3 {
    function version() external view returns (uint256);
    function pool() external view returns (address);
    function voter() external view returns (address);
    function epochLastUpdate() external view returns (uint16);
    function quotaRateParams(address token) external view returns (
        uint16 minRate, uint16 maxRate, uint96 totalVotesLpSide, uint96 totalVotesCaSide
    );
}

interface IGearStakingV3 {
    function version() external view returns (uint256);
    function gear() external view returns (address);
    function firstEpochTimestamp() external view returns (uint256);
    function getCurrentEpoch() external view returns (uint16);
    function balanceOf(address user) external view returns (uint256);
    function availableBalance(address user) external view returns (uint256);
    function successor() external view returns (address);
    function migrator() external view returns (address);
}

interface IBotListV3 {
    function version() external view returns (uint256);
    function botPermissions(address creditManager, address creditAccount, address bot) external view returns (uint192);
    function activeBots(address creditManager, address creditAccount) external view returns (address[] memory);
}

interface IControllerTimelockV3 {
    function version() external view returns (uint256);
    function vetoAdmin() external view returns (address);
    function GRACE_PERIOD() external view returns (uint256);
}

interface ILinearInterestRateModelV3 {
    function version() external view returns (uint256);
    function isBorrowingMoreU2Forbidden() external view returns (bool);
    function calcBorrowRate(uint256 expectedLiquidity, uint256 availableLiquidity, bool checkOptimalBorrowing)
        external
        view
        returns (uint256);
    function availableToBorrow(uint256 expectedLiquidity, uint256 availableLiquidity) external view returns (uint256);
    function getModelParameters() external view returns (
        uint16 U_1, uint16 U_2, uint16 R_base, uint16 R_slope1, uint16 R_slope2, uint16 R_slope3
    );
}

interface IGovernor {
    function timeLock() external view returns (address);
    function queueAdmins() external view returns (address[] memory);
    function vetoAdmin() external view returns (address);
    function isExecutionByContractsAllowed() external view returns (bool);
}

interface IERC20 {
    function name() external view returns (string memory);
    function symbol() external view returns (string memory);
    function decimals() external view returns (uint8);
    function totalSupply() external view returns (uint256);
    function balanceOf(address account) external view returns (uint256);
    function allowance(address owner, address spender) external view returns (uint256);
    function transfer(address to, uint256 amount) external returns (bool);
    function approve(address spender, uint256 amount) external returns (bool);
    function transferFrom(address from, address to, uint256 amount) external returns (bool);
}

// ============================================================================
// PoC TEST CONTRACT
// ============================================================================

contract PoCTest is Test {

    // =============================================
    // CORE V3 — DIRECT ADDRESSES (no proxies)
    // =============================================

    // Address Provider
    address constant ADDRESS_PROVIDER_V3  = 0x9ea7b04Da02a5373317D745c1571c84aaD03321D;

    // Pools (ERC4626 vaults)
    address constant POOL_USDC            = 0xda00000035fef4082F78dEF6A8903bee419FbF8E; // Trade USDC v3
    address constant POOL_WBTC            = 0xda00010eDA646913F273E10E7A5d1F659242757d; // Trade WBTC v3
    address constant POOL_WETH            = 0xda0002859B2d05F66a753d8241fCDE8623f26F4f; // Trade WETH v3

    // Pool Quota Keepers
    address constant PQK_USDC             = 0xC96C20E664303fB8C29ee6333055757AC7D484F4;
    address constant PQK_WBTC             = 0x7bbaeC0e41d133325a958edFA6Ef69A05477c444;
    address constant PQK_WETH             = 0x05eF8Da767687c0137aE143EB23883FcaD235ce7;

    // Interest Rate Models
    address constant IRM_1                = 0xff767BdCd76f6E5AF75957E15D5B2a8BFC43B4Bf;
    address constant IRM_2                = 0x86781a14F55677729b1C0394E06966BF8736bbbc;
    address constant IRM_3                = 0x602CA1F950c186e5795935AcFcbc64997f5a6d5a;

    // Price Oracle
    address constant PRICE_ORACLE_V3      = 0x599f585D1042A14aAb194AC8031b2048dEFdFB85;

    // Bot List
    address constant BOT_LIST_V3          = 0x6B24183313074ABb6E3B30Ea206F20c12205053a;

    // Controller Timelock
    address constant CONTROLLER_TIMELOCK  = 0xD8CeB2580F22E13D17031740af2e91e9e7A13347;

    // Gear Staking
    address constant GEAR_STAKING_V3      = 0x2fcbD02d5B1D52FC78d4c02890D7f4f47a459c33;

    // Gauges
    address constant GAUGE_USDC           = 0xFFD0C7474B074F8469a627a2d062D106ABc3B217;
    address constant GAUGE_WBTC           = 0x245F3c6AcdaBc0Ca10eBfC50EE26ab85566fc21c;
    address constant GAUGE_WETH           = 0xBFCA0Dafa3b7aEd9Db6A8B793Eba207BE1202aB3;

    // Credit Managers (USDC pool)
    address constant CM_USDC_1            = 0x3EB95430FdB99439A86d3c6D7D01C3c561393556;
    address constant CM_USDC_2            = 0xeA7c28428D3916Dbe2f113b8A6E6Dd0F3819C050;
    address constant CM_USDC_3            = 0x4E94Cd228eF386EBc32900EC745d1865934688A3;
    address constant CM_USDC_4            = 0xEfC134755aaf89FE84476946251680BeCe41246E;
    address constant CM_USDC_5            = 0xCAC3E41b9BAD20E2aa35E150De96eEfB2d043735;
    address constant CM_USDC_6            = 0x46709cA16b1FfEa5D6c6bB6b7E77Dd9e3B4908Ed;
    // Credit Managers (WBTC pool)
    address constant CM_WBTC_1            = 0xa30099925B14b00b76Ae2EfE2639CD01598fE68a;
    // Credit Managers (WETH pool)
    address constant CM_WETH_1            = 0x3F11758AcA3f2eB7a27828C9cBCD0B347944aC14;
    address constant CM_WETH_2            = 0x0b2486355E987586C32FC0FEEFE2943E396c484E;

    // Credit Facades (USDC pool)
    address constant CF_USDC_1            = 0x958cBC4AEA076640b5D9019c61e7F78F4F682c0C;
    address constant CF_USDC_2            = 0x5366B8C2dE34f614556D085961b3699Aa1755aF4;
    address constant CF_USDC_3            = 0xA391c8178d7B951C148302Afb6B20bCfD3BA29B6;
    address constant CF_USDC_4            = 0xd032e6A87872B0b14CEE17fB7981eD11745A4426;
    address constant CF_USDC_5            = 0xa27f3622930661fE202423a9383e5E70Cf59C4eE;
    address constant CF_USDC_6            = 0x840aC757450B2a35d1645167B706c9a83de8b613;
    // Credit Facades (WBTC pool)
    address constant CF_WBTC_1            = 0x313e1ce56A0386FBf9CC356E34646591b6c31C39;
    // Credit Facades (WETH pool)
    address constant CF_WETH_1            = 0xBF14e9E4d0119E093E1758A6c27799192da779c8;
    address constant CF_WETH_2            = 0xE1836e82FfF8C179A69D940B9C950d19A50A31f9;

    // Credit Configurators (USDC pool)
    address constant CC_USDC_1            = 0x7504B2119710C23818A31a0B5dDA04d84A3DA6C2;
    address constant CC_USDC_2            = 0x9A6b819491BA8a6a7615BB0fB78d393628df2d91;
    address constant CC_USDC_3            = 0xF60ab94843e8E31e9F7401db84E9d0c9688bFfa6;
    address constant CC_USDC_4            = 0x91F6C5BC5239a811262A34Ed8b1B748848d8b2e7;
    address constant CC_USDC_5            = 0x444FE6de4131866dA5191630E4648Ab36Ad1975b;
    address constant CC_USDC_6            = 0x2beA5596a1293BD738139C07a42E4D03C1393d01;
    // Credit Configurators (WBTC pool)
    address constant CC_WBTC_1            = 0x0dB809Abd33b82B86BF77D56dBe817bBa875feaD;
    // Credit Configurators (WETH pool)
    address constant CC_WETH_1            = 0x80A863Fe55Dbe9B2B4dD4e437Cd48A1C34A59aCf;
    address constant CC_WETH_2            = 0x07ef5771191825618F1806152F843e172edb50f6;

    // =============================================
    // GOVERNANCE — DIRECT ADDRESSES (no proxies)
    // =============================================
    address constant GOVERNOR             = 0x29B97F37B3E0C704bCFD785F5b7bBa2A0B7df2c7;
    address constant GEARBOX_CREATE2_FACTORY = 0x45d146CAA25aa565Cfc7434926633f4F1C97c873;

    // =============================================
    // ORACLES V3 — DIRECT ADDRESSES (no proxies)
    // =============================================
    // Composite Price Feeds
    address constant CPF_1                = 0xE72aFa8bA8845Bda2eDf13556C03A1B976bc91ED;
    address constant CPF_2                = 0xb6dA53dBD0A52Fe5f2023aC00977e3AcBB789005;
    address constant CPF_3                = 0xd52438425f22C641A03D5F8d8C33889881D9A494;

    // Curve Crypto LP Price Feeds
    address constant CURVE_CRYPTO_PF_1    = 0xAA5cBD81aC90c31Ad3E8A6532969D9e7825E4Bab;
    address constant CURVE_CRYPTO_PF_2    = 0x98A739c9D0bD1A16528848fF43287679aF03D9Bf;
    address constant CURVE_CRYPTO_PF_3    = 0x57C75D0B4FF645543077BB0Ec091685ec2c0aAe6;

    // Curve Stable LP Price Feeds
    address constant CURVE_STABLE_PF_1    = 0x6a221161f85EB51F6e833AF0cb07d543737B4345;
    address constant CURVE_STABLE_PF_2    = 0xfcCc06e904C43E7654C640036Afd9d546ffD842a;

    // ERC4626 Price Feed
    address constant ERC4626_PF           = 0xb2cb2e5632A2bc3aAcA593DDD87F185DC978fbf3;

    // Yearn Price Feeds
    address constant YEARN_PF_1           = 0xc21b3872B3d21Ab98aBCf329E089B567594877B9;
    address constant YEARN_PF_2           = 0x6c116450547340CBb1bEeD2118AD0f3776E0cD46;
    address constant YEARN_PF_3           = 0x7F6A406fDDc3dD02E6bd9c0ECe6fd5540CD70Ff4;

    // Zero Price Feed
    address constant ZERO_PF              = 0xE279B205e942f2f61380a1FC099B3AE2a152A516;

    // Redstone Price Feeds
    address constant REDSTONE_PF_1        = 0xB7552ef2A3Db35be75fe1C83BCB99edd2C8A9AAa;
    address constant REDSTONE_PF_2        = 0xa0b9387f0a74eCB9AC1a3BFE4Ada0E001ffE006b;
    address constant REDSTONE_PF_3        = 0xc7d319CF55F753d34439Dd91E4cAA21e1548207F;
    address constant REDSTONE_PF_4        = 0x3D690EF566a68BF3FFE4607D11d318e9BB259C3e;
    address constant REDSTONE_PF_5        = 0x007a36B491647EE735446A385f1E5E0eB3119746;
    address constant REDSTONE_PF_6        = 0xf052444960f80E4b32B8b886e9c51e4181123DAf;
    address constant REDSTONE_PF_7        = 0x7cA9Fd7dAf9938084B935F7E2ff87BC2A498585c;
    address constant REDSTONE_PF_8        = 0x8dbfaDd6e0be8FD0107429BE519DaB705BbbE6D2;
    address constant REDSTONE_PF_9        = 0xae9ee7D1336AaDBEf0105b0a8E272d80220e5945;
    address constant REDSTONE_PF_10       = 0x341dd338611e5ad3f15D35Cb803636851a0022E4;
    address constant REDSTONE_PF_11       = 0xAFC5080CcE75B26B32A7dAbc032eB66f3b8822C3;
    address constant REDSTONE_PF_12       = 0x744CB10cdf5eeaAE371df375c0367e83045F17DC;
    address constant REDSTONE_PF_13       = 0xaC4E9897587cF738C4B4f27cA0d55436d45b1b8B;

    // =============================================
    // INTEGRATION ADAPTERS V3 — DIRECT ADDRESSES
    // =============================================
    // UniswapV2 Adapters (sample)
    address constant UNI_V2_ADAPTER_1     = 0x2C2a0a6E9bF743388831662Df136D4Af63FdF24f;
    address constant UNI_V2_ADAPTER_2     = 0x4b57f9166D87d8b7489eaAE52fd3d7f1f0980b76;

    // UniswapV3 Adapters (sample)
    address constant UNI_V3_ADAPTER_1     = 0xea8199179D6A589A0C2Df225095C1DB39A12D257;
    address constant UNI_V3_ADAPTER_2     = 0xAe4d093C7322ecEC9234d480A459E3537Fd6029F;

    // CurveV1 Adapters (sample)
    address constant CURVE_ADAPTER_1      = 0x393b0008A433D192e9D4288F6d82325566c9AD5e; // 2Assets
    address constant CURVE_ADAPTER_2      = 0xf4E52a80B8C48810822d1FA20716e528d38A6d75; // 3Assets
    address constant CURVE_STETH_1        = 0x316Bd4d614681525ceBdb4EE54B7cE140127A5DA; // stETH

    // ERC4626 Adapters
    address constant ERC4626_ADAPTER_1    = 0xcA2Bbf4cE5E7b56bBc1e7b711856f7f38Dc23231;
    address constant ERC4626_ADAPTER_2    = 0x48AD4Ef1997228F9b97A542410f596466aFeD1bA;

    // YearnV2 Adapters (sample)
    address constant YEARN_ADAPTER_1      = 0x765Bac2c89dF16f24d4397FEA752905611f4392a;
    address constant YEARN_ADAPTER_2      = 0xdFCD898253a29993574d90b501328d2f02032765;

    // =============================================
    // ZAPPER CONTRACTS — DIRECT ADDRESSES
    // =============================================
    address constant DTOKEN_DEPOSIT_ZAPPER_1    = 0x9cc446982F5B421F87fCE15933992BD4656622B6;
    address constant DTOKEN_DEPOSIT_ZAPPER_2    = 0x882074EB81c383C3D334EdaE07388202Dc2a4336;
    address constant DTOKEN_DEPOSIT_ZAPPER_3    = 0xeE1E74b2C3c18C9fb4603Eb25105782B7F194ff7;
    address constant DTOKEN_FARMING_ZAPPER_1    = 0xF81Bb8Aab5D4b87C53A09659F34a549aEDd59748;
    address constant DTOKEN_FARMING_ZAPPER_2    = 0x7A3856ce354f1B8DC0D77fC9c67Ba4e0199F187B;
    address constant DTOKEN_FARMING_ZAPPER_3    = 0x68D1448a5c71D20972482E0dA1B1D94f760AC3cF;
    address constant UNDERLYING_DEPOSIT_ZAPPER  = 0xcAA199f91294E6Ee95f9Ea90fe716CbD2F9F2900;
    address constant UNDERLYING_FARMING_ZAPPER_1 = 0x53D5BD0E7fAa9ee3eafEf7C5572D54DB1b7f5b25;
    address constant UNDERLYING_FARMING_ZAPPER_2 = 0xc971dA32Ea8bb27927fe6d29A49bd696E85c5F96;
    address constant UNDERLYING_FARMING_ZAPPER_3 = 0x4D9ff90ACF0a008A22E419621ad86D240fB09631;
    address constant WETH_DEPOSIT_ZAPPER        = 0xfdBB83182078767dB0D41Aa7C5b06bA118495fC8;
    address constant WETH_FARMING_ZAPPER        = 0x76f09A46E36823733aD801575B47a956AA4838DA;

    // =============================================
    // LEGACY CONTRACTS — DIRECT ADDRESSES
    // =============================================
    address constant ACL                  = 0x523dA3a8961E4dD4f6206DBf7E6c749f51796bb3;
    address constant ACCOUNT_FACTORY      = 0x444CD42BaEdDEB707eeD823f7177b9ABcC779C04;
    address constant CONTRACTS_REGISTER   = 0xA50d4E7D8946a7c90652339CDBd262c375d54D99;
    address constant DEGEN_NFT            = 0xB829a5b349b01fc71aFE46E50dD6Ec0222A6E599;
    address constant GEAR_TOKEN           = 0xBa3335588D9403515223F109EdC4eB7269a9Ab5D;
    address constant TIMELOCK             = 0xa133C9A92Fb8dDB962Af1cbae58b2723A0bdf23b;

    // =============================================
    // COMMON EXTERNAL TOKENS
    // =============================================
    address constant WETH                 = 0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2;
    address constant USDC                 = 0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48;
    address constant USDT                 = 0xdAC17F958D2ee523a2206206994597C13D831ec7;
    address constant WBTC                 = 0x2260FAC5E5542a773Aa44fBCfeDf7C193bc2C599;
    address constant DAI                  = 0x6B175474E89094C44Da98b954EedeAC495271d0F;
    address constant STETH                = 0xae7ab96520DE3A18E5e111B5EaAb095312D7fE84;
    address constant WSTETH               = 0x7f39C581F595B53c5cb19bD0b3f8dA6c935E2Ca0;

    // =============================================
    // SETUP
    // =============================================

    function setUp() public {
        vm.createSelectFork(vm.envString("MAINNET_RPC_URL"));
    }

    // =============================================
    // PoC — Fill in your exploit below
    // =============================================

    function test_PoC() public {
        // Your exploit code here
    }
}
