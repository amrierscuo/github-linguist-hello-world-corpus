# #531 Pep8

## Verified on November 19, 2026

The official Pep/8 command-line assembler assembled the original source. The matching CPU simulator executed the program and emitted the exact greeting from the STRO trap.

Run `asem8 hello.pep && pep8 (stdin: l, hello, x, q)`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave756_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Pep8`, type `programming`, language_id `840372442`.

Print a zero-terminated string in the Pep/8 educational simulator.

## Toolchain and reproduction

Required genuine compiler/runtime, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

It requires the Pep/8 assembler/simulator and its OS, not Pep/9 or a different CPU.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
Open hello.pep in the official Pep/8 software, Assemble, then Run with its standard OS.
```

Expected result: The conforming result contains Hello, World!, according to the described scope.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

Original source with direct STRO, STOP and ASCII data after the code; tools not available.

Remaining requirements:

- Required pep8 compiler/interpreter and matching host libraries are not configured.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://www.computersystemsbook.com/4th-edition/pep8/](https://www.computersystemsbook.com/4th-edition/pep8/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.pep` | [hello.pep](hello.pep) Syntax and behavior verified |

</details>
