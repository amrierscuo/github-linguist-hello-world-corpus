# #313 Ink

Compile an Ink story that emits Hello, World! and reaches END.

## Toolchain

Official inklecate v1.2.1 Windows release; generated inkVersion 21

## Commands and procedure

inklecate -o build/hello.json hello.ink; inklecate -p hello.ink

## Expected result

Story JSON valid for the Ink runtime; Play emits the greeting and ends, exit 0.

## Status

syntax and behavior verified.

Both phases use the original inklecate tool; the compiler and Play runtime are real. Compiled JSON only in work.

Actual verification of 2026-10-08T12:29:57.976554+00:00 on Windows x64: [log](verification/result.json).
The log keeps the SHA-256 of sources and checker, the actual versions and commands, exit codes, stdout/stderr and test limits.

## Screenshot

![Screenshot of the Ink sample](verification/screenshot_20261224.png)

Complete window of Inky 0.15.2, the editor for ink, with its text size set to 150%. The sample is at the left and its output at the right. The recorded test used inklecate 1.2.1, the compiler without a window, on Windows.

Inky, © 2016 inkle Ltd., MIT License. The full notice is kept with the image. Toolbar icons: one from Inky's own icon font, and Entypo pictograms by Daniel Bruce, www.entypo.com, CC BY-SA 3.0. The image is excluded from the project's MIT License. [Inky notice](../../site/screenshots/Inky-MIT.txt), [ink](https://www.inklestudios.com/ink/), [Entypo](https://www.entypo.com/), [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/313.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51675652913/job/159738507429), [record with versions and SHA-256](verification/screenshot_20261224.json).

## Primary sources

- [https://github.com/inkle/ink](https://github.com/inkle/ink)
- [https://github.com/inkle/ink/releases/tag/v1.2.1](https://github.com/inkle/ink/releases/tag/v1.2.1)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.ink` | [hello.ink](hello.ink) verified |
