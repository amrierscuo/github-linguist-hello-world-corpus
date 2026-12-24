# #319 J

Write Hello, World! through the native file I/O of the J language.

## Toolchain

Official Jsoftware j9.6.3/j64/windows/commercial/www.jsoftware.com/2026-02-02T04:38:37/clang-19-1-5/SLEEF=1

## Commands and procedure

Jsoftware jconsole -jprofile version.ijs; Jsoftware jconsole -jprofile hello.ijs

## Expected result

Engine version observed; console Hello, World! plus newline; exit 0.

## Status

syntax and behavior verified.

The 1!:2 primitive with file number 2 writes to the console; 2!:55 ends the session with code 0. -jprofile directly selects this script without bootstrapping the standard library. The original Jsoftware jconsole is used.

Actual verification of 2026-10-08T12:32:59.299767+00:00 on Windows x64: [log](verification/result.json).
The log keeps the SHA-256 of sources and checker, the actual versions and commands, exit codes, stdout/stderr and test limits.

## Primary sources

- [https://www.jsoftware.com/help/dictionary/dx001.htm](https://www.jsoftware.com/help/dictionary/dx001.htm)
- [https://www.jsoftware.com/help/dictionary/dx002.htm](https://www.jsoftware.com/help/dictionary/dx002.htm)
- [https://www.jsoftware.com/help/dictionary/dx009.htm](https://www.jsoftware.com/help/dictionary/dx009.htm)
- [https://github.com/jsoftware/jsource/releases/tag/build96](https://github.com/jsoftware/jsource/releases/tag/build96)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.ijs` | [hello.ijs](hello.ijs), [version.ijs](version.ijs) verified |
