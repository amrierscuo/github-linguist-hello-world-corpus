# #450 Move

## Verified on November 18, 2026

The Move VM executed the original unit test. Its assertion confirmed the exact returned string.

Run `aptos move test --package-dir . --named-addresses std=0x1`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Move`, type `programming`, language_id `638334599`.

Build a module in the original Move language and test the function that returns a string.

## Toolchain and reproduction

Required genuine toolchain not available/configured, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Requires the move-language/move compiler/test runner and the MoveStdlib indicated in Move.toml, with a compatible version.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
move build; move test
```

Expected result: Hello, World!

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

Original module and tests; Move toolchain unavailable. No account or blockchain deployment is required.

Remaining requirements:

- Original Move compiler/test runner and matching stdlib are not configured.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://github.com/move-language/move](https://github.com/move-language/move)
- [https://move-language.github.io/move/strings.html](https://move-language.github.io/move/strings.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.move` | [greeting.move](sources/greeting.move) Syntax and behavior verified |

</details>
