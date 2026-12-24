# #765 WebAssembly

Canonical entry `WebAssembly`, type `programming`, language_id `956556503`.

WebAssembly module in WAT text format, with memory containing the greeting and exported functions that return its position and length.

## Toolchain and reproduction

wabt / Node.js 22.20.0, 1.0.39. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Node.js 22.20.0 and the npm package wabt, version in the log. `<prefisso-npm>/node_modules/wabt` must exist; the second argument is an already created external directory, where hello.wasm is to be written.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
node verify.cjs <prefisso-npm> <directory-output-esterna>
```

Expected result: Hello, World! and PASS after compilation, instantiation and memory read.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

WABT performs parseWat, resolveNames, validate and compilation. Node's native WebAssembly engine instantiates the bytecode; the driver invokes the exports and actually reads the memory to get the greeting.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://webassembly.github.io/spec/core/text/modules.html](https://webassembly.github.io/spec/core/text/modules.html)
- [https://github.com/WebAssembly/wabt](https://github.com/WebAssembly/wabt)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.wast` | [hello.wast](variants/wast-39778c33/hello.wast) created; verification pending |
| `.wat` | [hello.wat](hello.wat) verified |
