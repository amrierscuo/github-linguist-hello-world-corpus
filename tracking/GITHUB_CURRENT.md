# GitHub Languages observation

REST and GraphQL observation from 2026-12-13T14:17:32.573687+00:00, after pushing commit `11ca23ca343cc732f114e89adede20091a5eb43b`.

GitHub reported **all 578 expected names** and **289891 bytes**. Lean retained 13966 bytes, or 4.81767%.

ArkTS, Bend and LLVM TableGen, missing in the October 9 observation, are now reported with their own colors and IDs.

Tree-sitter Query is reported again, with 107 bytes. Linguist changed its type from `programming` to `data` in [github-linguist/linguist#8251](https://github.com/github-linguist/linguist/pull/8251), released in v9.8.x, and data languages are left out of repository statistics by default. The exact override for `examples/#725 Tree-sitter Query/hello.scm` therefore also sets `linguist-detectable=true`, as the [override documentation](https://github.com/github-linguist/linguist/blob/main/docs/overrides.md#detectable) describes. The previous observation of the same day, after commit `118855a941a38e6699b1bfc4132db5c27a44b903`, found 577 names before this override. Nothing else was relabeled to raise the count.

B4X appeared after an exact override for the genuine B4J module `examples/#051 B4X/Main.bas`. Its shared suffix was not distinguished without the IDE export header. The source, evidence and native checks remained unchanged. See the [B4X diagnosis](B4X_RECOGNITION.json).

Earlier observation, 2026-10-09 after commit `a664768c794aa6d6a5ded3a412e748c58939fd31`: 575 of 578 names and 273374 bytes. ArkTS, Bend and LLVM TableGen were then missing because they were on Linguist's main branch but not in the published v9.7.0 release.

[REST response](github_languages_current.json), [observed GraphQL colors and IDs](github_catalog_live.json), [mapping of the 578 names](GITHUB_RECOGNITION_TARGETS.json).

The local dashboard shows only aggregated programming and markup names, numbered #001..#578. Data, prose, variants, extensions and checks stay in the technical records. The numbers of the 836 canonical folders do not change. Aggregated statistics do not verify recognition of every individual file.

GraphQL colors and global GitHub IDs were observed from the service. Numeric YAML `language_id` values and catalog numbers serve different purposes. The UI uses a neutral color for `color: null`. The compact bar may group some names under Other. REST and GraphQL do not expose the cache commit.

Sources: [official overrides](https://github.com/github-linguist/linguist/blob/main/docs/overrides.md#detectable), [v9.7.0 release](https://github.com/github-linguist/linguist/releases/tag/v9.7.0), [GraphQL Language object](https://docs.github.com/en/graphql/reference/objects#language).
