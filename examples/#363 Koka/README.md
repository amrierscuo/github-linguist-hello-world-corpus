# #363 Koka

Entry and canonical order of the corpus's `reference/languages.yml`. Sources and fixtures are original.

## Goal

Compile Koka and print Hello, World!.

main uses val and the ++ concatenation operator. The original compiler parses and checks types, then compiles and links the C output. The binary runs only in the work directory.

## Toolchain and reproduction

Koka 3.2.9, C backend and GCC

Commands in the example folder with the tools available in PATH. Use a temporary copy for build and output; test dependencies are isolated in work.

```text
koka -o hello hello.kk
```

```text
./hello
```

## Expected result and status

stdout is exactly Hello, World! followed by a newline; exit0.

Artifact created: yes. syntax verified: yes. behavior verified: yes.

The `verification/toolchain.json` log records provenance and versions, SHA-256 of sources, actual commands, exit/stdout/stderr and test scope.

## Primary sources

- https://koka-lang.github.io/koka/doc/book.html
- https://github.com/koka-lang/koka/releases/tag/v3.2.9

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.kk` | [hello.kk](hello.kk) verified |
