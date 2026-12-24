# #161 Daslang

Print Hello, World! and newline from an exported main in Daslang gen2.

## Toolchain

Official Daslang 0.6.4 Windows portable bundle

## Commands and procedure

daslang --version; daslang hello.das

## Expected result

Exit 0; stdout exactly Hello, World! plus newline.

## Status

syntax and behavior verified.

The gen2 syntax uses braces and [export] for main. print does not add a newline: the source specifies it. The official bundle contains the interpreter and modules; its binary is used directly.

Actual verification of 2026-10-08T11:56:15.636441+00:00 on Windows x64: [log](verification/result.json).
Hashes of sources/checker, actual versions and commands, exit codes, stdout/stderr and test limits are in the log.

## Primary sources and format reference

- [https://daslang.io/doc/reference/tutorials/01_hello_world.html](https://daslang.io/doc/reference/tutorials/01_hello_world.html)
- [https://github.com/GaijinEntertainment/daScript/releases/tag/v0.6.4](https://github.com/GaijinEntertainment/daScript/releases/tag/v0.6.4)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.das` | [hello.das](hello.das) verified |
