# #265 Grace

## Latest recorded verification

**Syntax and behavior verified** on November 5, 2026.

The official Minigrace compiler parsed and compiled the unchanged Grace source with its standard dialect. The official Grace command-line runner, invoked through the pinned Node runtime rather than its machine-specific shebang, executed the resulting module and printed exactly Hello, World!.

[Native commands, versions, outputs and SHA-256](verification/native_20261105_batch_main.json). [Earlier evidence](verification/native.json).

## Extension results

- `.grace`: syntax and behavior verified.

<details>
<summary>Original instructions and earlier status</summary>

Canonical entry `Grace`, type `programming`, language_id `135`.

Interpolate an immutable binding in Grace and print the result with the standard dialect.

## Toolchain and reproduction

Required genuine toolchain not available/configured, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

The self-hosted compiler generates JavaScript; compile in a work copy to keep the source clean.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
minigrace-js hello.grace
```

Expected result: Compilation and execution of the source produce Hello, World!.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

The syntax of print without brackets and interpolation {name} follows Grace. The compiler and modules are not configured, so the flags remain false.

Remaining requirements:

- Minigrace compiler and standard dialect modules are not configured.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://github.com/gracelang/minigrace](https://github.com/gracelang/minigrace)
- [https://github.com/gracelang/language](https://github.com/gracelang/language)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.grace` | [hello.grace](hello.grace) syntax and behavior verified |

</details>
