# #330 Jai

## Goal

Print `Hello, World!` from the Jai `main` procedure using the `Basic` module.

## Verification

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
| `.jai` | [hello.jai](hello.jai) syntax and behavior verified with Jacket 0.46.1; see [evidence](verification/native_20261215_jacket_main.json) |
