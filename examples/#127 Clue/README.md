# #127 Clue

Canonical entry `Clue`, type `programming`, `language_id: 163763508`.

Compile the Clue source into Lua and run it in the official embedded interpreter to print the greeting.

## Toolchain and reproduction

Official Clue native compiler and embedded Lua interpreter, clue 3.4.7. Test environment: **Windows x64**.

Official portable distribution Clue 3.4.7 Windows x64 from the ClueLang/Clue repository. --dontsave prevents creating the generated Lua in the example folder; --execute uses the embedded interpreter feature.

Command/procedure from the example directory, except the build directory explicitly indicated:

```text
clue --dontsave --execute hello.clue
```

Exit 0; compiler banner plus a Hello, World! line.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

This is Clue by ClueLang, with Lua concatenation .. and C/Rust syntax; local and print are genuinely compiled. The log shows compilation and execution and records the SHA-256 of the official binary.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, exit codes, stdout/stderr,
toolchain versions and SHA-256 values for the artifacts. The `path_normalization` property documents
local path replacements. `<corpus>` identifies the related files included in the
final corpus, which were first verified in the staging directory.
The sources remain those identified by checksums. Availability checks of the
tools alone do not attest parsing or execution.
Dependencies and products stay in the work directory and are not included in the corpus.

## Primary sources

- [https://github.com/ClueLang/Clue](https://github.com/ClueLang/Clue)
- [https://github.com/ClueLang/Clue/wiki](https://github.com/ClueLang/Clue/wiki)
- [https://github.com/ClueLang/Clue/releases/tag/v3.4.7](https://github.com/ClueLang/Clue/releases/tag/v3.4.7)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.clue` | [hello.clue](hello.clue) verified |
