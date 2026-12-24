# #496 Omgrofl

Interpret Omgrofl and rofl assignments to emit the bytes of the greeting.

## Toolchain

Java openjdk 21.0.12.1 2026-08-18 LTS; OlegSmelov interpreter commit 6c621627b913771f3896c75ea8a27f06e34f2e65

## Procedure

Compile src/omgrofl of the tool with javac; java -cp <interpreter-classes> omgrofl.Main hello.omgrofl

## Expected result

Hello, World!

## Status

syntax and behavior verified.

Original program: a lol register is assigned the ASCII codes, rofl emits the bytes. Genuine community interpreter, not a parser built for this corpus.

Real check 2026-10-08T13:10:45.310605+00:00: [log](verification/result.json).
The log includes SHA-256 of sources/checker, versions, commands, exit codes, stdout/stderr and the scope of the check.

## Primary sources

- [https://github.com/OlegSmelov/omgrofl-interpreter](https://github.com/OlegSmelov/omgrofl-interpreter)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.omgrofl` | [hello.omgrofl](hello.omgrofl) verified |
