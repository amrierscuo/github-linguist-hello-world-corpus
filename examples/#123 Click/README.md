# #123 Click

## Verified on November 18, 2026

The native Click driver evaluated the unchanged active Script, printed the greeting, and exited.

Run `click hello.click`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Click`, type `programming`, `language_id: 61`.

Run a Click Active Script that emits Hello, World! and stops the userlevel driver.

## Toolchain and reproduction

Required native toolchain unavailable or not configured, unavailable version / not verified. Test environment: **Windows x64**.

Requires the userlevel driver of The Click Modular Router, compiled from the kohler/click repository with the standard Script element. No network card, real packet or kernel module is needed.

Command/procedure from the example directory, except the build directory explicitly indicated:

```text
click hello.click
```

Expected result: Click configuration accepted; one line Hello, World! in the Click diagnostic stream; driver terminated.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

The .click entry is the configuration language of the modular router. The file contains a Script element with TYPE ACTIVE, print and stop. The driver is not available: no parser/runtime is verified.

Remaining requirements:

- The Click Modular Router userlevel binary is not available; the Script configuration has not been parsed/run.

Actual log: [native.json](verification/native.json), with commands, exit codes, stdout/stderr,
toolchain versions and SHA-256 values for the artifacts. The `path_normalization` property documents
local path replacements. `<corpus>` identifies the related files included in the
final corpus, which were first verified in the staging directory.
The sources remain those identified by checksums. Availability checks of the
tools alone do not attest parsing or execution.
Dependencies and products stay in the work directory and are not included in the corpus.

## Primary sources

- [https://github.com/kohler/click](https://github.com/kohler/click)
- [https://github.com/kohler/click/blob/master/elements/standard/script.hh](https://github.com/kohler/click/blob/master/elements/standard/script.hh)
- [https://github.com/kohler/click/blob/master/doc/click.5](https://github.com/kohler/click/blob/master/doc/click.5)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.click` | [hello.click](hello.click) Syntax and behavior verified |

</details>
