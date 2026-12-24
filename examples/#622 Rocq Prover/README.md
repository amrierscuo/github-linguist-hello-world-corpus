# #622 Rocq Prover

Canonical entry and order from reference/languages.yml. The source and fixtures are original.

## Goal

Define the greeting and verify an equality proof, then evaluate it with Compute.

Native processing and the Coq kernel check greeting_value; Compute evaluates the concatenation. Coq8.18 is the version actually executed, not a Rocq9 runtime.

## Toolchain and reproduction

Original Coq8.18.0 (the language now called Rocq Prover)

Commands from the example folder; use tools installed in PATH and a temporary copy for build/output. The test dependencies are isolated in work.

```text
coqc hello.v
```

## Expected result and status

Compute produces "Hello, World!": the string and the test compile.

Artifact created: yes. syntax verified: yes. behavior verified: yes.

The verification/toolchain.json log records SHA-256 of the sources, provenance and versions, actual commands, exit/stdout/stderr and test scope.

## Primary sources

- https://rocq-prover.org/doc/V8.19.2/refman/language/core/definitions.html

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.v` | [hello.v](hello.v) verified |
| `.coq` | [hello.coq](variants/coq-98f35b68/hello.coq) created; verification pending |
