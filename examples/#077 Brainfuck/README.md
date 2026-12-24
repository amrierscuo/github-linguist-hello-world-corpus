# #077 Brainfuck

Canonical entry from the corpus's `reference/languages.yml`. The reference and its order remain unchanged. The source was written for this example.

## Goal

Run an original Brainfuck program that emits Hello, World! and a newline.

The program uses one cell and arithmetic changes between successive ASCII codes. The verification uses the native parser and interpreter of the upstream project; it does not use an interpreter written for this corpus.

## Toolchain and reproduction

fabianishere/brainfuck 2.7.3, original C interpreter compiled with GNU C

Command from the example folder, with the toolchain indicated available in the PATH. Run the build in a temporary copy to keep the generated files out of the corpus.

```text
Compile the upstream interpreter with the optional editline dependency disabled.
```

```text
brainfuck hello.bf
```

## Expected result and status

exact stdout Hello, World! followed by newline; exit 0.

Artifact created: yes. syntax verified: yes. behavior verified: yes.

The `verification/toolchain.json` log records actual commands, versions/origin of the toolchain, exit codes, stdout/stderr and SHA-256 of the tested sources.

## Primary sources

- https://github.com/fabianishere/brainfuck

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.b` | [hello.b](variants/ext-b-2e62/hello.b) created; verification pending |
| `.bf` | [hello.bf](hello.bf) verified |
