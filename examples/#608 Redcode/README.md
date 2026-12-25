# #608 Redcode

## Latest recorded verification

**Syntax and behavior verified** on November 5, 2026.

The genuine pMARS assembler accepted the original warrior. Its generated load listing contained the thirteen ASCII data fields decoding to Hello, World!, and a bounded native battle ran its JMP loop. This Redcode sample encodes data, does not print text. Display updates were disabled and no display environment was supplied.

[Native commands, versions, outputs and SHA-256](verification/native_20261105_batch_main.json). [Earlier evidence](verification/native.json).

## Screenshot

![Screenshot of the Redcode sample](verification/screenshot_20261224.png)

Complete window of pMARS 0.9.4. Its debugger lists the 13 data cells of the sample. The number before each comma is the code of one character of Hello, World!: 72 is H, 101 is e. The recorded test used the same version, built without its window.

pMARS, by Albert Ma, Nándor Sieben, Stefan Strack, Mintardjo Wangsawidjaja and contributors, GNU GPL 2.0 or later. The image is under the same license. The image is excluded from the project's MIT License. [GNU GPL 2.0](../../site/screenshots/licenses/GPL-2.0.txt), [Source of pMARS 0.9.4](https://launchpad.net/ubuntu/+source/pmars/0.9.4-1).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/608.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51675652913/job/159738507431), [record with versions and SHA-256](verification/screenshot_20261224.json).

## Extension results

- `.cw`: syntax and behavior verified.

<details>
<summary>Original instructions and earlier status</summary>

Canonical entry `Redcode`, type `programming`, language_id `321`.

Load an original Redcode warrior with the ASCII codes of the greeting in its data segment.

## Toolchain and reproduction

Required genuine pmars compiler/runtime, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

It requires pMARS ICWS-94 with CORESIZE 8000 and access to the memory view of the simulator.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
pmars -a hello.cw; pmars hello.cw hello.cw
```

Expected result: Hello, World! in the output or in the conforming data, according to the described scope.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

Redcode does not have string I/O: the goal is to assemble and observe the 13 A operands of the DAT, which reconstruct Hello, World!, while JMP keeps the process alive. Parser/simulator missing; no claim of console output.

Remaining requirements:

- Required pmars compiler/runtime and matching host resources are not available/configured.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [http://www.koth.org/pmars/](http://www.koth.org/pmars/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.cw` | [hello.cw](hello.cw) syntax and behavior verified |

</details>
