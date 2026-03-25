---
source: https://docs.gearbox.finance/curator-docs
crawled_at: 2026-03-25T13:58:21.088646
---

## [hashtag](https://docs.gearbox.finance/curator-docs\#key-concepts-and-system-overview)    Key concepts and system overview

With permissionless architecture Gearbox has became even more composable, evolving into a techical stack that allows growing lending businesses, developing DeFi ecosystems and deploy lending markets on any chain by enyone having interest and capacity to do so.

[https://permissionless.gearbox.foundation/arrow-up-right](https://permissionless.gearbox.foundation/) is the entrypoint for no-code deployment, curation and collaboration with Gearbox.

#### [hashtag](https://docs.gearbox.finance/curator-docs\#what-is-permissionless)    What is permissionless?

Anyone can deploy Market Configurator to create and manage Gearbox Markets without needing governance approval.

#### [hashtag](https://docs.gearbox.finance/curator-docs\#what-is-gearbox-market)    What is Gearbox Market?

Gearbox Market is a set of modular contracts allowing to facilitate lending, borrowing and productive usage of collaterals at rules set by Curator.
Properties of a single market include but are not limited to Underlying Token, its Price Feed, Interest Rate Model, collateral-specific Limits and Additional Rates.

#### [hashtag](https://docs.gearbox.finance/curator-docs\#what-is-gearbox-instance)    What is Gearbox Instance?

**Instance** = **Chain ID** activated by DAO for deployment + Chain-specific address of **DAO Treasury** \+ **Instance Owne** r multisig that helps configure chain-specific parameters but can't affect Markets configuration.

#### [hashtag](https://docs.gearbox.finance/curator-docs\#what-can-curator-change)    What can curator change?

The Curator can adjust all Market parameters, with a mandatory 24-hour timelock enforced at the smart-contract level for any changes.

#### [hashtag](https://docs.gearbox.finance/curator-docs\#what-is-possible-with-permissionless-curation)    What is possible with permissionless curation?

Each market consists of tens of contracts, including Pool, Oracle, IRM, Loss policy, Credit Managers and Adapters. Such modular architecture allows creating products with market-best flexibility and granular parametrization making Gearbox Protocol the premier platform for crafting sophisticated financial products that address specific market demands and drive long-term value creation.

Below is a diagram of the contracts and parameters that a curator can configure, so you can get an idea of how detailed market configuration can be.

![](https://docs.gearbox.finance/~gitbook/image?url=https%3A%2F%2F494588385-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252F9n0QLqkiJru3BYkpyr8F%252Fuploads%252FFhZMeAVeKxLdtB3RUd7z%252Fsystem.jpg%3Falt%3Dmedia%26token%3Df4eea86c-3a96-4eba-8306-5db461c6cd9e&width=768&dpr=3&quality=100&sign=d3edba2b&sv=2)

[NextCurator's operationschevron-right](https://docs.gearbox.finance/curator-docs/introduction/curators-operations)

Last updated 3 months ago