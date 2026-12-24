# #025 Aleo

## Verified on November 19, 2026

The native snarkVM parsed the unchanged source, evaluated greeting offline and returned a public array whose ASCII decoding is the exact greeting.

Run `cargo build && target/debug/corpus_greeting`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave800_main.json).

[Earlier evidence](verification/aleo-wasm.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Aleo`, type `programming`, `language_id: 566431048`.
`hello.aleo` is written in Aleo Instructions. The `greeting` function, without
arguments, builds a public array of thirteen `u8` that encodes
`Hello, World!` in ASCII. It is a local function of the program
`corpus_hello_world.aleo`; it is not a deployment.

## Toolchain and reproduction

Parser verified on Windows x64 with Node.js **22.20.0** and the official package
**@provablehq/wasm 0.12.0, mainnet**; SDK 0.12.0 available in the environment.
The verifier directly imports the SnarkVM WASM bindings. From the directory
of this example:

```powershell
npm --prefix .tools install --no-audit --no-fund --save-exact @provablehq/wasm@0.12.0
node verify.cjs .tools/node_modules hello.aleo --syntax-only
```

Syntax test result: `Program.fromString` accepts the program,
exposes only `greeting` with no inputs and rejects a non-existent instruction.
Both assertions produce `PASS` and the process ends with code 0.
For the behavior test still to be completed:

```powershell
node verify.cjs .tools/node_modules hello.aleo
```

This last command uses an ephemeral key that is not printed and runs the function
offline with `prove_execution=false`; may require initialization of parameters
SnarkVM. The expected output is
`[72u8, 101u8, 108u8, 108u8, 111u8, 44u8, 32u8, 87u8, 111u8, 114u8, 108u8, 100u8, 33u8]`.

## Status and evidence

Artifact created; syntax **verified**; behavior **pending**.
Residual Requirement: complete offline VM execution with parameters
the previous attempt via SDK did not
provide a complete execution log and is not counted. The current test
is limited to parsing and signature of the function; the temporary XHR files of that attempt
were moved out of the corpus.

Log: [aleo-wasm.json](verification/aleo-wasm.json), with output of the parser,
version, SHA-256 of the source and the verification. `path_normalization` describes
normalized paths; no VM execution result is attested.

## Official sources

- [Aleo array types and construction](https://docs.aleo.org/build/aleo-instructions/reference/types/index.html).
- [Official SDK and SnarkVM WASM bindings](https://github.com/ProvableHQ/sdk).

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.aleo` | [hello.aleo](hello.aleo) Syntax and behavior verified |

</details>
