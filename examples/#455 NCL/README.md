# #455 NCL

## Verified on November 18, 2026

The packaged NCAR NCL interpreter evaluated the unchanged original expression and printed the complete greeting.

Run `ncl -Q hello.ncl`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `NCL`, type `programming`, language_id `240`.

Print a concatenated string in NCAR NCL.

## Toolchain and reproduction

Required genuine toolchain not available/configured, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

It requires NCL and compatible NCAR scientific libraries. -Q suppresses banner, -n suppresses index in printed strings.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
ncl -Q -n hello.ncl
```

Expected result: Hello, World!

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

Original program; runtime not configured.

Remaining requirements:

- NCAR NCL interpreter and runtime libraries are not configured.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://www.ncl.ucar.edu/Document/Functions/Built-in/print.shtml](https://www.ncl.ucar.edu/Document/Functions/Built-in/print.shtml)
- [https://www.ncl.ucar.edu/Document/Manuals/Ref_Manual/NclStatements.shtml](https://www.ncl.ucar.edu/Document/Manuals/Ref_Manual/NclStatements.shtml)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.ncl` | [hello.ncl](hello.ncl) Syntax and behavior verified |

</details>
