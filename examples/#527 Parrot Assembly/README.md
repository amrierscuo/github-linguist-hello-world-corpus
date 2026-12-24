# #527 Parrot Assembly

## Verified on November 18, 2026

The native Parrot VM loaded the original source in its declared input mode and executed the greeting instructions.

Run `parrot hello.pasm`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Parrot Assembly`, type `programming`, language_id `279`.

Run PASM instructions that set the string register and invoke print.

## Toolchain and reproduction

Required genuine compiler/runtime, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

It requires Parrot VM with the PASM frontend.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
parrot hello.pasm
```

Expected result: The conforming result contains Hello, World!, according to the described scope.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

Original assembly source; interpreter not configured. The .pasm extension distinguishes the assembly from the generic entry and from PIR.

Remaining requirements:

- Required parrot compiler/interpreter and matching host libraries are not configured.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://parrot.github.io/html/docs/user/pasm/index.pod.html](https://parrot.github.io/html/docs/user/pasm/index.pod.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.pasm` | [hello.pasm](hello.pasm) Syntax and behavior verified |

</details>
