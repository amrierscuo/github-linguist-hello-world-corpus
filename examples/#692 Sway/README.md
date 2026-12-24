# #692 Sway

## Verified on November 18, 2026

The published compiler emitted the original script. The official VM invoked its original main function from a fixture assertion and checked the exact thirteen-byte return value.

Run `forc build; forc test original_entry_returns_greeting --test-threads 1 in the recorded isolated project`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

[Earlier evidence](verification/native.json).

[Prior attempt](verification/native_20261118_wave736_prior_attempt.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Sway`, type `programming`, language_id `271471144`.

Return a string of 13 characters from an original Sway script.

## Toolchain and reproduction

Required genuine forc compiler/runtime, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Requires Fuel Sway compiler/forc and a compatible local runner, without sending transactions.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
forc build; forc run --dry-run
```

Expected result: Hello, World! in the conforming result, according to the described scope.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

Sway here means the Fuel language, with str[ 13 ]; the program is not a configuration of the window manager of the same name. Toolchain absent.

Remaining requirements:

- Required forc toolchain and matching execution/format resources are not configured.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://fuellabs.github.io/sway/v0.31.0/basics/variables.html](https://fuellabs.github.io/sway/v0.31.0/basics/variables.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.sw` | [main.sw](src/main.sw) Syntax and behavior verified |

</details>
