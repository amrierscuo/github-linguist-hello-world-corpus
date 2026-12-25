# #223 GAML

## Verified on November 18, 2026

GAMA’s published headless engine instantiated the unchanged model and its global init printed the exact greeting.

Run `bash gama-headless.sh input.xml outputs`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

## Screenshot

![Screenshot of the GAML sample](verification/screenshot_20261224.png)

Complete window of GAMA 2025.06.4 after the experiment of the sample started, with its text enlarged. The greeting is in the console. The recorded test ran the same version without a window.

GAMA, © 2007-2025 UMI 209 UMMISCO IRD/SU & Partners, GNU GPL 3.0. The image is under the same license. The window is built on the Eclipse platform, Eclipse Public License 2.0. The image is excluded from the project's MIT License. [GNU GPL 3.0](../../site/screenshots/licenses/GPL-3.0.txt), [Source of GAMA 2025.06.4](https://github.com/gama-platform/gama/tree/2025.06.4).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/223.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51679171254/job/159750133410), [record with versions and SHA-256](verification/screenshot_20261224.json).

<details>
<summary>Earlier instructions and evidence</summary>

Entry and canonical order of the corpus's `reference/languages.yml`. Sources and fixtures are original.

## Goal

Initialize a GAMA model and write Hello, World! to the console.

The model declares global/init and a minimal GUI experiment. write uses GAML concatenation; it is not a Java program or a generic configuration file.

## Toolchain and reproduction

GAMA Platform with GAML runtime; actual version to be recorded

Commands in the example folder with the tools available in PATH. Use a temporary copy for build and output; test dependencies are isolated in work.

```text
Open hello.gaml in GAMA, start the greeting experiment.
```

## Expected result and status

The global/init section writes Hello, World! once.

Artifact created: yes. syntax verified: no. behavior verified: no.

Documented source; no native parser/compiler/runtime was run for this item.

Blockers: GAMA/Eclipse and GAML runtime not set up; no parser or GAMA experiment was run.

## Primary sources

- https://gama-platform.org/wiki/Introduction
- https://gama-platform.org/wiki/next/ModelOrganization

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.gaml` | [hello.gaml](hello.gaml) Syntax and behavior verified |

</details>
