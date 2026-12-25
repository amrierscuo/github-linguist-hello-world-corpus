# #708 Tape

## Verified on November 18, 2026

VHS used the unchanged tape to drive an isolated shell and recorded the actual terminal. The final frame contained the greeting as its own stdout line.

Run `VHS_BROWSER_PATH=<portable headless shell> vhs hello.tape; OCR final frame`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

[Earlier evidence](verification/toolchain.json).

## Screenshot

![Screenshot of the Tape sample](verification/screenshot_20261224.png)

Last frame of the animated GIF that the sample asks for, recorded by VHS 0.12.1. The [complete GIF](verification/screenshot_20261224.gif) is here too.

The image contains only a recording of this project's tape. VHS, by Charmbracelet, is distributed under the MIT License. The image is excluded from the project's MIT License. [VHS](https://github.com/charmbracelet/vhs).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/708.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726784634), [record with versions and SHA-256](verification/screenshot_20261224.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry and order from reference/languages.yml. The source and fixtures are original.

## Goal

Describe a terminal recording with echo Hello, World! in the VHS Tape language.

Tape .tape is the VHS recording language in the canonical entry. The original parser validates the file without starting a recording.

## Toolchain and reproduction

Original VHS0.12.1

Commands from the example folder; use tools installed in PATH and a temporary copy for build/output. The test dependencies are isolated in work.

```text
vhs validate hello.tape; vhs hello.tape
```

## Expected result and status

valid tape; the expected recording shows the command and Hello, World!.

Artifact created: yes. syntax verified: yes. behavior verified: no.

The verification/toolchain.json log records SHA-256 of the sources, provenance and versions, actual commands, exit/stdout/stderr and test scope.

Blockers: Recording/checking of the video not executed; requires ttyd, ffmpeg and a compatible browser.

## Primary sources

- https://github.com/charmbracelet/vhs

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.tape` | [hello.tape](hello.tape) Syntax and behavior verified |

</details>
