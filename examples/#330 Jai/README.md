# #330 Jai

## Goal

Print `Hello, World!` from the Jai `main` procedure using the `Basic` module.

## Status

Syntax and behavior: **pending**. The sample has not been compiled with Thekla's official Jai compiler, which is distributed only as a closed beta. Since 2026-12-17 the corpus counts only a language's official or reference toolchain as verification, so the Jacket run below is kept as reference evidence and is not counted.

Official check to run when the compiler is available: `jai hello.jai`, then run the produced executable and confirm `Hello, World!` followed by a newline.

## Reference run with an unofficial implementation

The unchanged [`hello.jai`](hello.jai) passed a syntax check, ran in the interpreter, and compiled to a native Windows executable with [Jacket](https://github.com/matteopolak/jacket) 0.46.1 and its bundled `Basic` standard library. The interpreter and native executable each printed exactly `Hello, World!` followed by a newline.

Jacket is an independent, unofficial Jai implementation. This check verifies compatibility with Jacket, not with Thekla's official Jai distribution. No .NET runtime, desktop application, or popup was used.

- Compiler check: `jaic -check hello.jai`
- Interpreter run: `jaic -interp hello.jai`
- Native build: `jaic hello.jai -exe build\hello.exe -intermediate_path build\obj`
- Native run: `build\hello.exe`

Full commands, outputs, exit codes, hashes, platform and release provenance are in [the evidence record](verification/native_20261215_jacket_main.json).

## Sources

- [GitHub Linguist Jai samples](https://github.com/github-linguist/linguist/tree/main/samples/Jai)
- [Jai project](https://www.jai-lang.org/)
- [Jacket source repository](https://github.com/matteopolak/jacket)
- [Jacket 0.46.1 release](https://github.com/matteopolak/jacket/releases/tag/v0.46.1)

## Extension coverage

| Extension | File / status |
| --- | --- |
| `.jai` | [hello.jai](hello.jai) created; verification pending (unofficial Jacket 0.46.1 [reference run](verification/native_20261215_jacket_main.json) only) |
