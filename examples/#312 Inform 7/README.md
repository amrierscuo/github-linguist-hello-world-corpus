# #312 Inform 7

Compile an Inform 7 story that greets at startup and ends.

## Toolchain

inform7 version 10.1.2 'Krypton' (29 August 2022); Inform 6 Inform 6.41 for Linux (22nd July 2022); Frotz 2.54

## Commands and procedure

inform7 -internal <vendor-resources> -external build/external -transient build/transient -no-index -no-problems -no-census-update -format=Inform6/16 -source hello.ni -o build/hello.inf; inform6 -wSDv8 build/hello.inf build/hello.z8; dfrotz -m build/hello.z8 (stdin: quit plus newline)

## Expected result

Transcript contains Hello, World!; quit closes the final menu and runtime ends with exit 0.

## Status

syntax and behavior verified.

The rules in natural language are compiled by Inform 7, translated into the Inform 6 backend and interpreted by Frotz as a true Z-machine v8 story. The standard final menu is part of the transcript; no stdout composed only of the greeting is required. Story/Inter/output binaries remain in work.

Actual verification of 2026-10-08T12:34:30.772531+00:00 on WSL Ubuntu 24.04.3 x86_64: [log](verification/result.json).
The log keeps the SHA-256 of sources and checker, the actual versions and commands, exit codes, stdout/stderr and test limits.

## Screenshot

![Screenshot of the Inform 7 sample](verification/screenshot_20261224.png)

Complete window of the story player Gargoyle 2023.1. It plays the story that Inform 7 10.1.2 made from the sample. The window was made smaller and its text larger. The recorded test played the story in the text-only version of Frotz 2.54.

Gargoyle, by Tor Andersson and contributors, GNU GPL 3.0 in this Ubuntu package. The image is under the same license. Inform 7 is by Graham Nelson, Artistic License 2.0. The image is excluded from the project's MIT License. [GNU GPL 3.0](../../site/screenshots/licenses/GPL-3.0.txt), [Inform 7](https://ganelson.github.io/inform-website/), [Source of Gargoyle 2023.1](https://github.com/garglk/garglk/tree/2023.1).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/312.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51677551601/job/159744783986), [record with versions and SHA-256](verification/screenshot_20261224.json).

## Primary sources

- [https://github.com/ganelson/inform/releases/tag/v10.1.2](https://github.com/ganelson/inform/releases/tag/v10.1.2)
- [https://ganelson.github.io/inform-website/](https://ganelson.github.io/inform-website/)
- [https://davidgriffith.gitlab.io/frotz/](https://davidgriffith.gitlab.io/frotz/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.ni` | [hello.ni](hello.ni), [hello.ni](variants/i7x-25250f70/hello.ni) created; verification pending |
| `.i7x` | [Corpus Greeting.i7x](variants/i7x-25250f70/Corpus%20Greeting.i7x) created; verification pending |
