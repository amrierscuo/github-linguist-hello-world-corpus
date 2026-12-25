# #607 Red

## Verified on November 18, 2026

The original source emitted the exact greeting through the official native interpreter, with an explicit exit status from the console.

Run `red-cli-066 then do %hello.red and quit 0`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

[Earlier evidence](verification/native.json).

## Screenshot

![Screenshot of the Red sample](verification/screenshot_20261224.png)

Complete graphical console of Red 0.6.6 after it ran the sample, with its text enlarged. The recorded test used the text console of the same version.

Red, © 2011-2019 Red Foundation, Boost Software License 1.0 for the console and BSD 3-Clause License for the rest. Both notices are kept with the image. The image is excluded from the project's MIT License. [Red console notice](../../site/screenshots/Red-BSL-BSD.txt), [Red notice](../../site/screenshots/Red-BSD-3.txt), [Red](https://www.red-lang.org/).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/607.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726784620), [record with versions and SHA-256](verification/screenshot_20261224.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Red`, type `programming`, language_id `320`.

Run a Red program with a composed string and print.

## Toolchain and reproduction

Required genuine red compiler/runtime, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Requires the official Red distribution with a compatible console/runtime.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
red hello.red
```

Expected result: Hello, World! in the output or in the conforming data, according to the described scope.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

Original Red source; toolchain not configured. Red and Rebol are verified separately.

Remaining requirements:

- Required red compiler/runtime and matching host resources are not available/configured.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://www.red-lang.org/p/documentation.html](https://www.red-lang.org/p/documentation.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.red` | [hello.red](hello.red) Syntax and behavior verified |
| `.reds` | [hello.reds](variants/reds-e7c6c4d7/hello.reds) created; verification pending |

</details>
