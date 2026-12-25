# #136 Cooklang

Canonical entry `Cooklang`, type `markup`, `language_id: 788037493`.

Represent the greeting as the title and instruction of a Cooklang recipe and verify the extracted objects: water, cookware and timers.

## Toolchain and reproduction

Official CookCLI Cooklang parser — cookcli 0.37.0 - in food we trust. Test environment: **Windows x64**.

Official CookCLI 0.37.0 portable Windows x64. The recipe uses YAML frontmatter, ingredients @, cookware # and timer ~ according to the extensions supported by this version.

Command/procedure from the example directory, except the build directory explicitly indicated:

```text
cook --version; cook recipe hello.cook --format json
```

Expected result: Valid JSON: title Hello, World!, servings 1, water 250 ml, cookware kettle/cup, timer 1 minutes; parsing exit 0.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The authentic parser produces the JSON model, and the test compares the structured values listed above. It is a verification of the recipe data, not an execution or a physical cooking result. Neither the AI import function nor an API key is needed.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, exit codes, stdout/stderr,
toolchain versions and SHA-256 values for the artifacts. The `path_normalization` property documents
local path replacements. `<corpus>` identifies the related files included in the
final corpus, which were first verified in the staging directory.
The sources remain those identified by checksums. Availability checks of the
tools alone do not attest parsing or execution.
Dependencies and products stay in the work directory and are not included in the corpus.

## Screenshot

![Screenshot of the Cooklang sample](verification/screenshot_20261224.png)

Recipe part of the page that the local web server of CookCLI 0.37.0 made from the sample, shown in Google Chrome. The top bar was left out. The recorded test ran on Windows and printed the recipe as JSON.

CookCLI, © 2021-2023 Alexey Dubovskoy, MIT License. Button icons: Heroicons, © 2020 Refactoring UI Inc., MIT License. Both notices are kept with the image. Emoji: Noto Color Emoji by Google, SIL Open Font License 1.1. The image is excluded from the project's MIT License. [CookCLI notice](../../site/screenshots/CookCLI-MIT.txt), [Heroicons notice](../../site/screenshots/Heroicons-MIT.txt), [Cooklang](https://cooklang.org/).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/136.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726784069), [record with versions and SHA-256](verification/screenshot_20261224.json).

## Primary sources

- [https://cooklang.org/docs/spec/](https://cooklang.org/docs/spec/)
- [https://cooklang.org/cli/commands/recipe/](https://cooklang.org/cli/commands/recipe/)
- [https://github.com/cooklang/cookcli/releases/tag/v0.37.0](https://github.com/cooklang/cookcli/releases/tag/v0.37.0)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.cook` | [hello.cook](hello.cook) verified |
