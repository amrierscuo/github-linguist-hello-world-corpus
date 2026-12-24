# #526 Parrot

## Verified on November 18, 2026

The original PASM bytes were staged with the suffix selected by the Parrot VM. The native VM used the assembler frontend and the unchanged program emitted the exact greeting.

Run `cp hello.parrot hello.pasm; parrot hello.pasm`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Parrot`, type `programming`, language_id `278`.

Provide an original input to the generic Parrot VM and print the greeting.

## Toolchain and reproduction

Required genuine compiler/runtime, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Parrot and the PASM frontend. The .parrot file is source text in assembly format, explicitly selected with -a; it is not invented bytecode.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
parrot -a hello.parrot
```

Expected result: The conforming result contains Hello, World!, according to the described scope.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

Parrot is the VM common to the PASM and PIR entries; this generic entry uses its canonical extension with a selection of the frontend. Toolchain absent, both flags pending.

Remaining requirements:

- Required parrot compiler/interpreter and matching host libraries are not configured.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://parrot.github.io/html/docs/intro.pod.html](https://parrot.github.io/html/docs/intro.pod.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.parrot` | [hello.parrot](hello.parrot) Syntax and behavior verified |

</details>
