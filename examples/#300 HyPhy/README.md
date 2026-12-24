# #300 HyPhy

Entry and canonical order of the corpus's `reference/languages.yml`. Sources and fixtures are original.

## Goal

Interpret a HyPhy HBL batch and print the greeting through fprintf(stdout,...).

The .bf file is HyPhy Batch Language, distinct from Brainfuck. greeting is a string expression and fprintf emits the value. The program does not require genetic data, sequence analysis or statistical calculation; the log proves the original runtime.

## Toolchain and reproduction

HyPhy2.5.59(MP), Linux x86SSE4 binary and Ubuntu packages2.5.59+dfsg-1build3

Commands in the example folder with the tools available in PATH. Use a temporary copy for build and output; test dependencies are isolated in work.

```text
hyphy hello.bf
```

## Expected result and status

stdout is exactly Hello, World! followed by a newline; exit 0.

Artifact created: yes. syntax verified: yes. behavior verified: yes.

The `verification/toolchain.json` log records provenance and versions, SHA-256 of sources, actual commands, exit/stdout/stderr and test scope.

## Primary sources

- https://hyphy.org/
- https://github.com/veg/hyphy
- https://raw.githubusercontent.com/veg/hyphy/master/tests/hbltests/RegressionTesting/LocalReferenceBug.bf

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.bf` | [hello.bf](hello.bf) verified |
