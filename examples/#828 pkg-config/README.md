# #828 pkg-config

## Latest recorded verification

Latest extension checks:
- `.pc.in`: Native CMake configured the original pkg-config template with its documented prefix/version. The genuine pkg-config consumer read greeting=Hello, World!, version 1.0.0 and prefix /corpus/example from the generated metadata, using only an isolated package search directory. [Evidence](verification/native_20261105_batch_2e70632e696e.json).

Read pkg-config metadata and the greeting variable.

## Toolchain

pkg-config 1.8.1

## Procedure

PKG_CONFIG_PATH =<cartella-assoluta> pkg-config --validate hello; pkg-config --variable=greeting hello

## Expected result

Hello, World!

## Status

syntax and behavior verified.

The library is illustrative: Libs/Cflags empty. pkg-config checks the file and really resolves the greeting variable; no invented library is searched for.

Real check 2026-10-08T13:48:50.733718+00:00: [log](verification/result.json).
The log includes SHA-256 of sources/checker, versions, commands, exit codes, stdout/stderr and the scope of the check.

## Primary sources

- [https://people.freedesktop.org/~dbn/pkg-config-guide.html](https://people.freedesktop.org/~dbn/pkg-config-guide.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.pc` | [hello.pc](hello.pc) verified |
| `.pc.in` | [hello.pc.in](variants/pc-in-477d8206/hello.pc.in) syntax and behavior verified |