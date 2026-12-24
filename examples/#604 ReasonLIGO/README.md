# #604 ReasonLIGO

## Verified on November 18, 2026

The official LIGO command executable interpreted the original source in its declared dialect and returned the exact greeting.

Run `ligo interpret result --init-file hello.religo --syntax reasonligo`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `ReasonLIGO`, type `programming`, language_id `319002153`.

Define and evaluate a string function in the historical ReasonLIGO dialect.

## Toolchain and reproduction

Required genuine ligo compiler/runtime, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Requires a LIGO release that supports ReasonLIGO; modern releases may have removed the frontend.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
ligo interpret result --init-file hello.religo --syntax reasonligo
```

Expected result: Hello, World! in the output or in the conforming data, according to the described scope.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

Original function with a World parameter; historical compiler unavailable. No chain, wallet or deployment required.

Remaining requirements:

- Required ligo compiler/runtime and matching host resources are not available/configured.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://gitlab.com/ligolang/ligo/-/tree/dev/src/test/contracts](https://gitlab.com/ligolang/ligo/-/tree/dev/src/test/contracts)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.religo` | [hello.religo](hello.religo) Syntax and behavior verified |

</details>
