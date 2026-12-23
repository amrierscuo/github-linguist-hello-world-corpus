# #396 Lobster

Fill out and execute Lobster to print your greeting.

## Toolchain

Official aardappel Lobster release v2026.8 Windows x64

## Commands and procedure

lobster --help; lobster --no-crash-dialog hello.lobster

## Expected result

Compiler/VM original accept print; stdout Hello, World! plus newline; exit 0.

## Status

syntax and behavior verified.

Lobster is the language by Wouter van Oortmerssen (aardappel); the log also records the hash of the real engine. These are not other products with the same name.

Actual verification of 2026-10-08T12:49:26.320562+00:00 on Windows x64: [log](verification/result.json).
The log keeps the SHA-256 of sources and checker, the actual versions and commands, exit codes, stdout/stderr and test limits.

## Primary sources

- [https://aardappel.github.io/lobster/getting_started.html](https://aardappel.github.io/lobster/getting_started.html)
- [https://github.com/aardappel/lobster/releases/tag/v2026.8](https://github.com/aardappel/lobster/releases/tag/v2026.8)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.lobster` | [hello.lobster](hello.lobster) verified |
