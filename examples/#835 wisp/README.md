# #835 wisp

Interpret Wisp as indented Scheme syntax.

## Toolchain

guile (GNU Guile) 3.0.9; original Wisp1.0.13 reader

## Procedure

guile --language=wisp hello.wisp after configuring the original Wisp reader.

## Expected result

Hello, World!

## Status

syntax and behavior verified.

Two original expressions equivalent to (display...) and (newline); the authentic Wisp reader is required.

Real check 2026-10-08T13:50:50.760897+00:00: [log](verification/result.json).
The log includes SHA-256 of sources/checker, versions, commands, exit codes, stdout/stderr and the scope of the check.

## Primary sources

- [https://www.draketo.de/software/wisp](https://www.draketo.de/software/wisp)
- [https://www.draketo.de/proj/wisp/](https://www.draketo.de/proj/wisp/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.wisp` | [hello.wisp](hello.wisp) verified |
