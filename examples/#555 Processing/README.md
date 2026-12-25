# #555 Processing

## Verified on November 18, 2026

The official Processing compiler built the untouched sketch and its original setup ran in an offscreen display, printed the greeting and exited.

Run `xvfb-run -a processing-java --sketch=<directory>/Hello --run`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

## Screenshot

![Screenshot of the Processing sample](verification/screenshot_20261224.png)

Complete editor window of Processing 4.5.7 after it ran the sample, with its text size set to 16. The sketch draws nothing: it only writes the greeting to the console at the bottom. The recorded test ran the same version without the editor.

Processing editor, © 2012-2023 The Processing Foundation, © 2004-2012 Ben Fry and Casey Reas, © 2001-2004 Massachusetts Institute of Technology, GNU GPL 2.0 only. The image is under the same license. The image is excluded from the project's MIT License. [GNU GPL 2.0](../../site/screenshots/licenses/GPL-2.0.txt), [Source of Processing 4.5.7](https://github.com/processing/processing4/tree/processing-1435-4.5.7).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/555.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51677551601/job/159744783929), [record with versions and SHA-256](verification/screenshot_20261224.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry and order from reference/languages.yml. The source and fixtures are original.

## Goal

Run an original Processing sketch and print Hello, World!.

The Hello directory contains Hello.pde. setup declares a String variable, calls println and ends the sketch with exit; Processing preprocessing is distinct from javac on a generic C/Java file.

## Toolchain and reproduction

Original Processing Java mode; version to be recorded

Commands from the example folder; use tools installed in PATH and a temporary copy for build/output. The test dependencies are isolated in work.

```text
processing-java --sketch=Hello --run
```

## Expected result and status

Hello, World! followed by a newline; exit0.

Artifact created: yes. syntax verified: no. behavior verified: no.

Documented source; no original parser/compiler/runtime was run for this item.

Blockers: Processing/Java-mode preprocessor and host not prepared.

## Primary sources

- https://processing.org/reference/println_.html
- https://processing.org/reference/exit_.html

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.pde` | [Hello.pde](Hello/Hello.pde) Syntax and behavior verified |

</details>
