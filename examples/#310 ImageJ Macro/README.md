# #310 ImageJ Macro

Run an original ImageJ macro in batch mode and print the greeting.

## Toolchain

ImageJ 1.54g; Microsoft OpenJDK 21.0.12.1

## Commands and procedure

java -Djava.awt.headless=true -jar ij.jar -batch hello.ijm

## Expected result

Runtime exit 0; stdout Hello, World! plus newline.

## Status

syntax and behavior verified.

The macro uses print, without GUI operations or images. ImageJVersion.java queries the real runtime to record ij.IJ.getVersion (); it does not implement the macro interpreter.

Actual verification of 2026-10-08T12:29:58.567762+00:00 on Windows x64: [log](verification/result.json).
The log keeps the SHA-256 of sources and checker, the actual versions and commands, exit codes, stdout/stderr and test limits.

## Screenshot

![Screenshot of the ImageJ Macro sample](verification/screenshot_20261224.png)

Main window of ImageJ 1.54g and, directly below it, the Log window with the greeting. Both are complete. The recorded test ran the same version on Windows, without a window.

ImageJ, by Wayne Rasband at the U.S. National Institutes of Health, is in the public domain. NIH does not endorse this project. The image is excluded from the project's MIT License. [ImageJ](https://imagej.net/ij/).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/310.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726784239), [record with versions and SHA-256](verification/screenshot_20261224.json).

## Primary sources

- [https://imagej.net/ij/plugins/command-line-macros.html](https://imagej.net/ij/plugins/command-line-macros.html)
- [https://imagej.net/ij/developer/macro/functions.html](https://imagej.net/ij/developer/macro/functions.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.ijm` | [hello.ijm](hello.ijm) verified |
