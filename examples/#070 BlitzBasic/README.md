# #070 BlitzBasic

## Verification status

Syntax and behavior: **verified** on December 27, 2026 with Blitz3D NG 2.00.

## Official run on December 27, 2026

Blitz3D NG compiled the unchanged file into a Windows program. The program opened its window and showed Hello, World!, as the picture shows. The compiler and the check wrote:

```text
$ blitzcc64.exe -o hello.exe hello.bb
$ hello.exe
Blitz3D-NG V2.00
Creating executable "hello.exe"...
window ' ' after 429 ms
```

The compiler refused a copy with a misspelled command: Function 'prnt' not found. The run was on a GitHub-hosted Windows Server 2025 runner. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/52119836674/job/161161894593), [check script](../../tools/official/windows.ps1) and [commands, output and SHA-256](verification/native_20261227_official.json).

Limits:

- The greeting was read by eye in the picture: Print writes only into the window.
- The sample was corrected on this day. It ended right after Print, so its window closed in about a fifth of a second. It now waits for a key with `WaitKey`, as the examples of the Blitz3D manual do.
- Blitz3D NG is not the original program. Blitz Research's own Blitz3D is a free download that needs a click on its page, and it was not tried.
- The check also sent a key to the window, but the program did not end. It was then stopped.

![Hello, World! in white letters at the top of a black window](verification/native_20261227_official.png)

Window of the program that Blitz3D NG 2.00 made from the sample, without the window frame.

The image contains only this project's text, drawn by the Blitz3D NG runtime. Blitz3D NG is distributed under the zlib License. The image is excluded from the project's MIT License.

## Earlier run on November 19, 2026

The same compiler accepted the former version of the file. The program itself did not run. [Evidence](verification/native_20261119_wave800_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry from the corpus's `reference/languages.yml`. The reference and its order remain unchanged. The source was written for this example.

## Goal

Run Print in BlitzBasic and display Hello, World!.

The .bb extension is shared with BitBake, but this file uses Blitz3D's BASIC syntax. The source does not require graphics, media or external resources.

## Toolchain and reproduction

Official Blitz3D/BlitzBasic for Windows; actual version to be recorded

Command from the example folder, with the toolchain indicated available in the PATH. Run the build in a temporary copy to keep the generated files out of the corpus.

```text
Open hello.bb in the Blitz3D IDE and use Build and Run (F5).
```

```text
Run the program from the same IDE operation.
```

## Expected result and status

The output window shows Hello, World!; the program finishes with End.

Artifact created: yes. syntax verified: no. behavior verified: no.

The source is documented; no native parser or runtime has been run for this item.

Blockers: Blitz3D compiler/IDE unavailable; build and visual output remain to be verified in the original software.

## Primary sources

- https://blitzresearch.itch.io/blitz3d
- https://github.com/blitz-research/blitz3d

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.bb` | [hello.bb](hello.bb), [consumer.bb](variants/ext-decls-2e6465636c73/consumer.bb) created; verification pending |
| `.decls` | [hello.decls](variants/ext-decls-2e6465636c73/hello.decls) created; verification pending |
