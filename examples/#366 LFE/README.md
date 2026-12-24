# #366 LFE

Entry and canonical order of the corpus's `reference/languages.yml`. Sources and fixtures are original.

## Goal

Compile LFE to BEAM and run the Hello, World! greeting.

defmodule exports main/0; io:format uses the ~s format with a list containing World. The original LFE compiler is built from the genuine Erlang source; BEAM runs the produced module.

## Toolchain and reproduction

LFE 2.2.2, Erlang OTP 25/ERTS 13.2.2.5

Commands in the example folder with the tools available in PATH. Use a temporary copy for build and output; test dependencies are isolated in work.

```text
lfec hello.lfe
```

```text
erl -noshell -pa . -eval "hello:main(), halt(0)."
```

## Expected result and status

stdout is exactly Hello, World! followed by a newline; exit0.

Artifact created: yes. syntax verified: yes. behavior verified: yes.

The `verification/toolchain.json` log records provenance and versions, SHA-256 of sources, actual commands, exit/stdout/stderr and test scope.

## Primary sources

- https://lfe.io/learn/
- https://github.com/lfe/lfe/tree/v2.2.2

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.lfe` | [hello.lfe](hello.lfe) verified |
