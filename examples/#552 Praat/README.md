# #552 Praat

Canonical entry and order from reference/languages.yml. The source and fixtures are original.

## Goal

Execute a Praat script and write Hello, World! in the Info window/batch stdout.

audience$ is a Praat string. writeInfoLine uses the native command; the batch runtime returns UTF16LE output, decoded in the log and compared with the greeting. No audio is recorded or played.

## Toolchain and reproduction

Official Windows Praat7.0.02 x64v1

Commands from the example folder; use tools installed in PATH and a temporary copy for build/output. The test dependencies are isolated in work.

```text
Praat.exe --run hello.praat
```

## Expected result and status

Hello, World! followed by a newline; exit0.

Artifact created: yes. syntax verified: yes. behavior verified: yes.

The verification/toolchain.json log records SHA-256 of the sources, provenance and versions, actual commands, exit/stdout/stderr and test scope.

## Screenshot

![Screenshot of the Praat sample](verification/screenshot_20261224.png)

Complete Info window of Praat 7.0.02 after it ran the sample, with the text of its menus enlarged. The recorded test ran the same version on Windows.

Praat, © 1992-2026 Paul Boersma, David Weenink and Anastasia Shchupak, GNU GPL 3.0 or later. The image is under the same license. The image is excluded from the project's MIT License. [GNU GPL 3.0](../../site/screenshots/licenses/GPL-3.0.txt), [Source of Praat 7.0.02](https://github.com/praat/praat.github.io/tree/v7.0.02).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/552.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726784371), [record with versions and SHA-256](verification/screenshot_20261224.json).

## Primary sources

- https://www.fon.hum.uva.nl/praat/manual/Scripting.html
- https://github.com/praat/praat/releases/tag/v7.0.02

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.praat` | [hello.praat](hello.praat) verified |
