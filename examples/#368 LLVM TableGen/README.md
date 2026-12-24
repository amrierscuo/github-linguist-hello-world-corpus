# #368 LLVM TableGen

Entry and canonical order of the corpus's `reference/languages.yml`. Sources and fixtures are original.

## Goal

Evaluate an LLVM TableGen record and obtain Text=Hello, World!.

The Greeting class receives audience, !strconcat builds the value and def Hello specializes World. The goal is a record evaluated by the real TableGen, without simulating a machine architecture.

## Toolchain and reproduction

LLVM TableGen18.1.3

Commands in the example folder with the tools available in PATH. Use a temporary copy for build and output; test dependencies are isolated in work.

```text
llvm-tblgen hello.td -print-records
```

## Expected result and status

The record def Hello contains text string = "Hello, World!"; exit 0.

Artifact created: yes. syntax verified: yes. behavior verified: yes.

The `verification/toolchain.json` log records provenance and versions, SHA-256 of sources, actual commands, exit/stdout/stderr and test scope.

## Primary sources

- https://llvm.org/docs/TableGen/ProgRef.html
- https://llvm.org/docs/CommandGuide/tblgen.html

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.td` | [hello.td](hello.td) verified |
