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

## Primary sources

- https://www.fon.hum.uva.nl/praat/manual/Scripting.html
- https://github.com/praat/praat/releases/tag/v7.0.02

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.praat` | [hello.praat](hello.praat) verified |
