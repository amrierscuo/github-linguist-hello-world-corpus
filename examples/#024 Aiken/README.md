# #024 Aiken

Canonical entry `Aiken`, type `programming`, `language_id: 899409497`.
`lib/hello.ak` exposes `greeting() -> ByteArray` and returns the UTF-8 bytes of
`Hello, World!`. Two Aiken tests compare the result with the thirteen expected
bytes and with a different text. `aiken.toml` describes the project without dependencies.

## Toolchain and reproduction

verified on Windows x64 with the official **Aiken v1.1.23+8949565** binary.
Install the official 1.1.23 distribution, then from the directory of this example:

```powershell
aiken --version
aiken check --skip-tests .
aiken check .
```

Expected result: typecheck with code 0 and two tests passed —
`greeting_has_exact_bytes`, `greeting_rejects_other_text`, without failures.
The tests are performed by the Plutus VM integrated in Aiken. The greeting
in the `ByteArray` type represents UTF-8 bytes; it is not a message printed on the console.

## Status and evidence

Artifact created; syntax **verified**; behavior **verified** in the VM.
Negative control: an incomplete bracket in the signature of `greeting` was rejected by
the compiler with code 1. The test uses an isolated copy of the project with the same
bytes of artifacts; it does not add build products to the corpus. No residual
requirement for these tests; no wallet or transactions are required.

Log: [aiken.json](verification/aiken.json), with commands, complete report of the two
tests and SHA-256. The official Windows archive has SHA-256
`8f91dfea06a80ddab139db6bce788c7f1a6cc3850c21b44ae6350afe181239ee`,
compared on the runner with the checksum of the distribution. `path_normalization`
describes normalized paths; sources and results are unchanged.

## Official sources

- [ByteArray and literal notations](https://aiken-lang.org/language-tour/primitive-types).
- [Test Aiken and VM](https://aiken-lang.org/language-tour/tests).
- [v1.1.23 distribution and checksum](https://github.com/aiken-lang/aiken/releases/tag/v1.1.23).

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.ak` | [hello.ak](lib/hello.ak) verified |
