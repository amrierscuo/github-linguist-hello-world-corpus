# #393 Literate Haskell

Interpret a Bird-style literate Haskell program that prints the greeting.

## Toolchain

Genuine Hugs98 September 2006; Ubuntu package 98.200609.21-6build3 Haskell98 mode

## Commands and procedure

HUGSDIR=<hugs-library> runhugs +98 -P<bundled-library-paths> hello.lhs

## Expected result

Lines starting with > recognized; main: IO (); Hello, World! output plus newline.

## Status

syntax and behavior verified.

The original Hugs98 interpreter directly analyzes .lhs and checks the types; it has not been converted to .hs by a custom parser. The Haskell98 and base libraries are those of the tool. It is a verification against the Haskell98 standard, without a modern GHC claim.

Actual verification of 2026-10-08T12:51:44.086941+00:00 on WSL Ubuntu 24.04.3 x86_64: [log](verification/result.json).
The log keeps the SHA-256 of sources and checker, the actual versions and commands, exit codes, stdout/stderr and test limits.

## Primary sources

- [https://www.haskell.org/onlinereport/literate.html](https://www.haskell.org/onlinereport/literate.html)
- [https://www.haskell.org/hugs/](https://www.haskell.org/hugs/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.lhs` | [hello.lhs](hello.lhs) verified |
