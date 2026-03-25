---
source: https://docs.gearbox.finance/curator-docs/introduction/tooling-for-curators
crawled_at: 2026-03-25T13:58:21.089211
---

## [hashtag](https://docs.gearbox.finance/curator-docs/introduction/tooling-for-curators\#essential-tooling-for-curators)    Essential tooling for curators

Gearbox goes beyond providing just a protocol by offering a complete ecosystem of tools tailored for curators. These tools enable:

- **Market Configuration**: Safely set up and manage lending markets with intuitive interfaces.

- **Transaction Integrity**: Ensure the accuracy and security of transactions before they are executed onchain.

- **Pre-Deployment Testing**: Test changes in a controlled environment to validate configurations and prevent errors.

- **Multi-Chain Support**: Operate seamlessly on almost any EVM-compatible blockchain.


#### [hashtag](https://docs.gearbox.finance/curator-docs/introduction/tooling-for-curators\#curation-supply-chain)    Curation Supply Chain

The curation supply chain in Gearbox is supported by a set of specialized tools designed to streamline market deployment and transaction management while prioritizing security and transparency.

**Permissionless Interface**

- **URL**: [https://permissionless.gearbox.foundation/curatorsarrow-up-right](https://permissionless.gearbox.foundation/curators)

- **Purpose**: Enables curators to create transaction batches for market deployment and configuration using human-readable tables. The interface generates transaction data, which is uploaded to IPFS, with the Content Identifier (CID) signed by the GIP creator to prevent phishing.

- **Note**: This interface can't modify onchain state directly; it consists both of a frontend and backend maintained by Gearbox contributors. Therefore it shouldn't be perceived as a final source of truth for onchain state or actions.


![](https://docs.gearbox.finance/~gitbook/image?url=https%3A%2F%2F4271965891-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fpcj4vgsOuQfPmnWXPHll%252Fuploads%252FvlxFxKAnymp7wCnSrlWQ%252Fimage.png%3Falt%3Dmedia%26token%3Dc00cfb41-7cb2-4dc0-8a87-f12bd73f716a&width=768&dpr=3&quality=100&sign=d25239e1&sv=2)

**Permissionless Safe**

- **URL:** [**https://safe.gearbox.finance/** arrow-up-right](https://safe.gearbox.finance/)

- **Repository**: [https://github.com/Gearbox-protocol/permissionless-safearrow-up-right](https://github.com/Gearbox-protocol/permissionless-safe)

- **Purpose**: An open-source, IPFS-hosted version of the Safe Multisig UI designed to review and sign transactions securely in a human-readable format. It eliminates backend dependencies to mitigate risks like Bybit-type attacks and performs checks of IPFS CID signature to prevent phishing.

- **Note**: The open-source nature and IPFS hosting ensure users can verify the code's integrity.


![](https://docs.gearbox.finance/~gitbook/image?url=https%3A%2F%2F4271965891-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fpcj4vgsOuQfPmnWXPHll%252Fuploads%252FCdXQNEmluDKyI2Zl8xtY%252Fimage.png%3Falt%3Dmedia%26token%3D73b13c8f-01cb-4410-8206-5db40503236c&width=768&dpr=3&quality=100&sign=6baef4b1&sv=2)

**Anvil Fork-Based Simulations**

- **Purpose**: A unique Gearbox service that allows curators to test market configurations and transaction changes on a fork of the blockchain before onchain execution. This ensures the correctness of state changes and supports testing of various Gearbox components, including liquidators, routers, and frontends.


![](https://docs.gearbox.finance/~gitbook/image?url=https%3A%2F%2F4271965891-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fpcj4vgsOuQfPmnWXPHll%252Fuploads%252Fx1q2b4vzt5TBUWycZvtl%252Fimage.png%3Falt%3Dmedia%26token%3D69267153-97d5-4104-91d2-831654a2bc79&width=768&dpr=3&quality=100&sign=742ffaa8&sv=2)

[PreviousCuration planschevron-left](https://docs.gearbox.finance/curator-docs/introduction/curation-plans) [NextDeployment addresseschevron-right](https://docs.gearbox.finance/curator-docs/introduction/deployment-addresses)

Last updated 2 months ago