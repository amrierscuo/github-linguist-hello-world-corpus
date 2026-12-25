# #569 Pyret

## Verified on November 18, 2026

The official Pyret compiler translated the exact source. Running its generated program emitted the original greeting.

Run `pyret --port <private-socket> hello.arr --outfile greeting.jarr; node greeting.jarr with the pinned npm dependency directory`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

## Screenshot

![Screenshot of the Pyret sample](verification/screenshot_20261224.png)

Pyret editor from the package pyret-embed 0.1.11, shown in Google Chrome after it ran the sample. Its footer was hidden. The output is at the right: the printed text and, below it, the value of the expression. The recorded test used the Pyret command line 0.1.29.

Pyret, © 2014 Joe Gibbs Politz and others, Apache License 2.0. The notice is kept with the image. Icons: Font Awesome 4.6.3 by Dave Gandy, SIL Open Font License 1.1. The image is excluded from the project's MIT License. [Pyret notice](../../site/screenshots/Pyret-LICENSE.txt), [Apache License 2.0](../../site/screenshots/licenses/Apache-2.0.txt), [Pyret](https://pyret.org/), [Font Awesome 4 licenses](https://fontawesome.com/v4/license/).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/569.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726784370), [record with versions and SHA-256](verification/screenshot_20261224.json).

<details>
<summary>Earlier instructions and evidence</summary>

Evaluate the original Pyret program.

## Toolchain

Pyret compiler/runtime

## Procedure

Open hello.arr in code.pyret.org and press Run; or use the official CLI of the recorded version.

## Expected result

Hello, World!

## Status

Syntax and behavior verification pending.



Remaining requirements:
- Pyret compiler/runtime not set up; evaluation pending.

## Primary sources

- [https://pyret.org/docs/latest/](https://pyret.org/docs/latest/)
- [https://code.pyret.org/](https://code.pyret.org/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.arr` | [hello.arr](hello.arr) Syntax and behavior verified |

</details>
