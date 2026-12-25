# #393 Literate Haskell

## Verification status

Syntax and behavior: **verified** on December 25, 2026 with GHC 9.14.1 and Hugs 98.

## Official run on December 25, 2026

GHC is the compiler of the Haskell project, and Hugs is an older interpreter for Haskell 98. Both read the unchanged literate file:

```text
$ runhugs +98 hello.lhs
Hello, World!
$ ghc -v0 hello.lhs -o hello
$ ./hello
Hello, World!
```

A copy with the sentence marked as code was refused by both programs: a syntax error in Hugs, a parse error in GHC. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51840617014/job/160270354682) and [commands, output and SHA-256](verification/native_20261225_official.json).

Limit:

- The sentence in the sample was Italian. It was translated into English on this day; the code is the same.

## Earlier run on October 8, 2026

Hugs 98 ran the file with the Italian sentence. The output was the same. [Evidence](verification/result.json).

<details>
<summary>Earlier instructions and evidence</summary>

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

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.lhs` | [hello.lhs](hello.lhs) verified |
