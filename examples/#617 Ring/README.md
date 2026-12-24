# #617 Ring

## Latest recorded verification

**Syntax and behavior verified** on November 5, 2026.

The official Ring1.27 console VM compiled the unchanged source and executed see/concatenation, emitting the exact greeting and LF. Only ANSI-C language/VM/standard-function sources were built; no GUI extensions, IDE or system installation.

[Native commands, versions, outputs and SHA-256](verification/native_20261105_target546_main.json). [Earlier evidence](verification/native.json).

Current native command or procedure: `ring hello.ring`.

## Extension results

- `.ring`: syntax and behavior verified.

<details>
<summary>Original instructions and earlier status</summary>

Canonical entry `Ring`, type `programming`, language_id `431`.

Run a Ring program with see and concatenation.

## Toolchain and reproduction

Required genuine ring compiler/runtime, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Requires official ring and compatible libraries/runtime.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
ring hello.ring
```

Expected result: Hello, World! in the output or in the conforming data, according to the described scope.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

Original program; interpreter not configured.

Remaining requirements:

- Required ring compiler/runtime and matching host resources are not available/configured.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://ring-lang.github.io/doc1.25/introduction.html](https://ring-lang.github.io/doc1.25/introduction.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.ring` | [hello.ring](hello.ring) syntax and behavior verified |

</details>
