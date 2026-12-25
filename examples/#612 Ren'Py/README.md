# #612 Ren'Py

## Verified on November 18, 2026

RenPy processed the unchanged story. A small test callback observed the exact dialogue text received by the engine at the original start label.

Run `xvfb-run -a renpy.sh <scratch project>`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

[Earlier evidence](verification/native.json).

## Screenshot

![Screenshot of the Ren'Py sample](verification/screenshot_20261224.png)

Complete game window drawn by Ren'Py 8.6.1, with the interface that it makes for a new project. Only the text size was changed, from 22 to 44.

Ren'Py, by Tom Rothamel and contributors, is distributed under the MIT License. The interface that it makes for a new project is under CC0 1.0. The image is excluded from the project's MIT License. [Ren'Py](https://www.renpy.org/).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/612.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51677551601/job/159744784094), [record with versions and SHA-256](verification/screenshot_20261224.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Ren'Py`, type `programming`, language_id `322`.

Show the greeting as dialogue at the start point of an original Ren’Py project.

## Toolchain and reproduction

Required genuine renpy compiler/runtime, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Requires a compatible Ren’Py SDK and the project in the current directory with game/script.rpy.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
renpy . lint; renpy .
```

Expected result: Hello, World! in the output or in the conforming data, according to the described scope.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

Original source with a start label and a dialogue statement, no comments. SDK/lint/display not configured.

Remaining requirements:

- Required renpy compiler/runtime and matching host resources are not available/configured.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://www.renpy.org/doc/html/quickstart.html](https://www.renpy.org/doc/html/quickstart.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.rpy` | [script.rpy](game/script.rpy) Syntax and behavior verified |

</details>
