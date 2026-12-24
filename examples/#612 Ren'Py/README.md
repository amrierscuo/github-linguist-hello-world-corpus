# #612 Ren'Py

## Verified on November 18, 2026

RenPy processed the unchanged story. A small test callback observed the exact dialogue text received by the engine at the original start label.

Run `xvfb-run -a renpy.sh <scratch project>`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

[Earlier evidence](verification/native.json).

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
