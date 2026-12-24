# #685 Stylus

Canonical entry `Stylus`, type `markup`, language_id `359`.

Compile Stylus into a CSS content rule that contains the greeting.

## Toolchain and reproduction

Official stylus compiler/parser, 0.64.0. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Authentic Stylus 0.64.0 compiler.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
npm install --prefix .tools stylus@0.64.0; node verify.cjs .tools build
```

Expected result: Hello, World! in the conforming result, according to the described scope.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The generated CSS contains the correct selector and content. Semantic scope: CSS generation, not browser display.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://stylus-lang.com/docs/](https://stylus-lang.com/docs/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.styl` | [hello.styl](hello.styl) verified |
