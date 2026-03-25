---
source: https://docs.gearbox.finance/curator-docs/curation-step-by-step/create-a-new-curator-market-configurator
crawled_at: 2026-03-25T13:58:21.089473
---

The **Market Configurator** serves as the central administration contract for a lending business.

It acts as the root permission node. From this single point of control, Curators deploy new markets, adjust risk parameters, and manage fee distribution. This contract must be deployed once per blockchain network.

## [hashtag](https://docs.gearbox.finance/curator-docs/curation-step-by-step/create-a-new-curator-market-configurator\#prerequisites)    Prerequisites

circle-check

## [hashtag](https://docs.gearbox.finance/curator-docs/curation-step-by-step/create-a-new-curator-market-configurator\#separation-of-drafting-vs.-signing)    Separation of Drafting vs. Signing

The Gearbox Curation Interface is a **drafting tool**, not a signing terminal.

- **Drafting:** You may connect **any** standard wallet (e.g., a hot wallet) to the Gearbox UI to configure parameters and generate transaction files.

- **Signing:** The actual execution happens securely within the Gearbox Safe interface ( [https://safe.gearbox.finance/arrow-up-right](https://safe.gearbox.finance/))

- **Benefit:** Operations teams can draft complex updates without requiring the Admin/Signers to connect their high-security wallets to the web interface.


circle-exclamation

## [hashtag](https://docs.gearbox.finance/curator-docs/curation-step-by-step/create-a-new-curator-market-configurator\#recommendation-for-mpc-users-fordefi-fireblocks-etc)    Recommendation for MPC Users (Fordefi, Fireblocks, etc.)

Institutional MPC wallets often lack direct support for batch transaction builders.

- **Recommendation:** Deploy a **1/1 Safe Multisig** with your MPC address as the sole signer.

- **Why:** This acts as a compatibility layer, allowing you to utilize the Gearbox Safe interface and transaction batching flow while retaining the custody security of your MPC provider.


## [hashtag](https://docs.gearbox.finance/curator-docs/curation-step-by-step/create-a-new-curator-market-configurator\#deployment-walkthrough)    Deployment walkthrough

**Access the Interface:** [https://permissionless.gearbox.foundation/curatorsarrow-up-right](https://www.google.com/url?sa=E&q=https%3A%2F%2Fpermissionless.gearbox.foundation%2Fcurators)

spaces%2F9n0QLqkiJru3BYkpyr8F%2Fuploads%2FuR65FqEWMVzqxHTPATPZ%2Fmc%20creation.mp4

PausePlay

% buffered00:00

03:19

Exit fullscreenEnter fullscreenGo to original URL

Your browser does not support HTML5 videos.

1

## [hashtag](https://docs.gearbox.finance/curator-docs/curation-step-by-step/create-a-new-curator-market-configurator\#define-governance-roles)    Define Governance Roles

- **Admin Address:**



  - _Function:_ Primary governance. Can modify all parameters subject to a **24-hour timelock**.

  - _Recommendation:_ Main Safe Multisig (or 1/1 Safe for MPC users).


- **Emergency Admin:**



  - _Function:_ Crisis response. Can disable specific tokens and perform limited list of emergency actions instantly (bypassing timelock).

  - _Recommendation:_ A separate Security Multisig or secure Hardware Wallet.


- **Fee Collector:**



  - _Function:_ Revenue destination. Receives all accrued interest and liquidation fees.


- **Transaction Format:**



  - Select **SAFE** to generate a compatible JSON file.


chevron-rightUI walkthrough [hashtag](https://docs.gearbox.finance/curator-docs/curation-step-by-step/create-a-new-curator-market-configurator#ui-walkthrough)

![](https://docs.gearbox.finance/~gitbook/image?url=https%3A%2F%2F4271965891-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fpcj4vgsOuQfPmnWXPHll%252Fuploads%252FqsUC2RnPEeiYRMzz3MyM%252FScreenshot%25202026-01-04%2520at%252016.52.47.png%3Falt%3Dmedia%26token%3D2a69139e-e0e0-4261-93e9-8f1f4e8e018e&width=768&dpr=3&quality=100&sign=bf8ab6c9&sv=2)

![](https://docs.gearbox.finance/~gitbook/image?url=https%3A%2F%2F494588385-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252F9n0QLqkiJru3BYkpyr8F%252Fuploads%252FY9PPOJEmHAPr2ISLMjCp%252Fimage.png%3Falt%3Dmedia%26token%3D6ca8fa03-654e-4f58-95d3-18a2319c10bd&width=768&dpr=3&quality=100&sign=e1b13fc6&sv=2)

2

#### [hashtag](https://docs.gearbox.finance/curator-docs/curation-step-by-step/create-a-new-curator-market-configurator\#execute-transactions-in-safe-ui)    Execute transactions in Safe UI

The interface generates a JSON file containing the deployment bytecode.

1. Navigate to the **Safe App** (using the Admin wallet defined in Step 1).

2. Open the **Transaction Builder** application.

3. Upload the generated JSON file.

4. Review the transaction details and execute.


chevron-rightUI walkthrough [hashtag](https://docs.gearbox.finance/curator-docs/curation-step-by-step/create-a-new-curator-market-configurator#ui-walkthrough-1)

![](https://docs.gearbox.finance/~gitbook/image?url=https%3A%2F%2F494588385-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252F9n0QLqkiJru3BYkpyr8F%252Fuploads%252FjkhEEqcsYRPDY81zZzi7%252FScreenshot%25202025-06-29%2520at%252020.50.25.png%3Falt%3Dmedia%26token%3D1230377c-9a90-44c3-ad33-564eddbca68f&width=768&dpr=3&quality=100&sign=1c0619d5&sv=2)

![](https://docs.gearbox.finance/~gitbook/image?url=https%3A%2F%2F494588385-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252F9n0QLqkiJru3BYkpyr8F%252Fuploads%252FkwiGb4pH2pXY8kVP1EBH%252FScreenshot%25202025-06-29%2520at%252020.51.31.png%3Falt%3Dmedia%26token%3D550e47f5-df8e-4bf0-a5a2-c0f8e46d8340&width=768&dpr=3&quality=100&sign=802ac6&sv=2)

3

#### [hashtag](https://docs.gearbox.finance/curator-docs/curation-step-by-step/create-a-new-curator-market-configurator\#sync-permissionless-interface)    Sync Permissionless Interface

Once the transaction is confirmed onchain, the Gearbox interface must index the new Configurator.

1. Navigate to the **Instances Page** on the Gearbox UI.

2. Select the relevant chain and click **Sync**.

3. Wait for the sync to complete. The new Market Configurator will appear in the dashboard.


chevron-rightUI walkthrough [hashtag](https://docs.gearbox.finance/curator-docs/curation-step-by-step/create-a-new-curator-market-configurator#ui-walkthrough-2)

On Instances Page click on a chain where you've deployed Market Configurator

![](https://docs.gearbox.finance/~gitbook/image?url=https%3A%2F%2F494588385-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252F9n0QLqkiJru3BYkpyr8F%252Fuploads%252F0i6a7MWauVHrdABhDlqW%252Fimage.png%3Falt%3Dmedia%26token%3Dbe76ecfe-e927-42c1-9645-978bc33d1238&width=768&dpr=3&quality=100&sign=84f37786&sv=2)

Click on a Sync button and wait for Sync to end

![](https://docs.gearbox.finance/~gitbook/image?url=https%3A%2F%2F494588385-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252F9n0QLqkiJru3BYkpyr8F%252Fuploads%252FiGHemRXlguvlrfdWh5ta%252FScreenshot%25202025-06-29%2520at%252020.57.33.png%3Falt%3Dmedia%26token%3Daa2dce2a-4c22-4d04-9465-f1d565e6056b&width=768&dpr=3&quality=100&sign=8ae6ff0e&sv=2)

### [hashtag](https://docs.gearbox.finance/curator-docs/curation-step-by-step/create-a-new-curator-market-configurator\#next-steps)    Next Steps

With the Market Configurator deployed, the infrastructure is ready for the first lending Market.

[PreviousDeployment addresseschevron-left](https://docs.gearbox.finance/curator-docs/introduction/deployment-addresses) [NextCreate a Marketchevron-right](https://docs.gearbox.finance/curator-docs/curation-step-by-step/create-a-market)

Last updated 2 months ago