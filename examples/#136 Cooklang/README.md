# #136 Cooklang

Canonical entry `Cooklang`, type `markup`, `language_id: 788037493`.

Represent greeting as title and instruction of a Cooklang recipe and check out the extracted objects: water, containers and timers.

## Toolchain and reproduction

Official CookCLI Cooklang parser — cookcli 0.37.0 - in food we trust. Test environment: **Windows x64**.

CookCLI official 0.37.0 portable Windows x64. The recipe uses YAML frontmatter, ingredients @, cookware # and timer ~ according to the extensions supported by this version.

Comando/procedura from the example directory, except the build directory explicitly indicated:

```text
cook --version; cook recipe hello.cook --format json
```

Expected result: JSON valid: title Hello, World!, servings 1, toilet 250 ml, cookware kettle/cup, timer 1 minutes; parsing exit 0.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The authentic parser produces the JSON model, and the test compares the structured values listed above. It is a verification of the recipe data, not an execution or a physical cooking result. Neither the AI import function nor an API key is needed.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, exit codes, stdout/stderr,
toolchain versions and SHA-256 values for the artifacts. The `path_normalization` property documents
local route replacements. `<corpus>` identifies the relative files included in
final corpus, which were first verified in the staging directory.
sources remain those identified by checksums. The only offspring of availability
instruments do not attest parsing or execution.
in the work directory and are not included in the corpus.

## Primary sources

- [https://cooklang.org/docs/spec/](https://cooklang.org/docs/spec/)
- [https://cooklang.org/cli/commands/recipe/](https://cooklang.org/cli/commands/recipe/)
- [https://github.com/cooklang/cookcli/releases/tag/v0.37.0](https://github.com/cooklang/cookcli/releases/tag/v0.37.0)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.cook` | [hello.cook](hello.cook) verified |
