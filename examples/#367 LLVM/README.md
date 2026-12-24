# #367 LLVM

Entry and canonical order of the corpus's `reference/languages.yml`. Sources and fixtures are original.

## Goal

Assemble LLVM IR and run main, which prints Hello, World! through puts.

The 14-byte array includes the NUL terminator. main calls puts with an LLVM pointer and returns 0; llvm-as checks IR and types, lli runs the code with native JIT.

## Toolchain and reproduction

LLVM 18.1.3 Ubuntu, llvm-as and lli

Commands in the example folder with the tools available in PATH. Use a temporary copy for build and output; test dependencies are isolated in work.

```text
llvm-as hello.ll -o hello.bc
```

```text
lli hello.bc
```

## Expected result and status

stdout is exactly Hello, World! followed by a newline; exit0.

Artifact created: yes. syntax verified: yes. behavior verified: yes.

The `verification/toolchain.json` log records provenance and versions, SHA-256 of sources, actual commands, exit/stdout/stderr and test scope.

## Primary sources

- https://llvm.org/docs/LangRef.html
- https://llvm.org/docs/CommandGuide/lli.html

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.ll` | [hello.ll](hello.ll) verified |
