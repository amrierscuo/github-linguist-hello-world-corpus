# #531 Pep8

## Verified on November 19, 2026

The official Pep/8 command-line assembler assembled the original source. The matching CPU simulator executed the program and emitted the exact greeting from the STRO trap.

Run `asem8 hello.pep && pep8 (stdin: l, hello, x, q)`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave756_main.json).

[Earlier evidence](verification/native.json).

## Screenshot

![Screenshot of the Pep8 sample](verification/screenshot_20261224.png)

Part of the window of Pep/8 8.3 after it ran the sample: the source code, the object code, the assembler listing, the processor, the input and the output. The menu and the toolbar were left out. The recorded test used the terminal programs of Pep/8 8.1.0.

Pep/8, © 2009 J. Stanley Warford, Pepperdine University, GNU GPL 3.0 or later. The image is under the same license. The image is excluded from the project's MIT License. [GNU GPL 3.0](../../site/screenshots/licenses/GPL-3.0.txt), [Source of Pep/8 8.3](https://github.com/StanWarford/pep8/tree/v8.3).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/531.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51675652913/job/159738507418), [record with versions and SHA-256](verification/screenshot_20261224.json).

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
