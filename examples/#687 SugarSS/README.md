# #687 SugarSS

Canonical entry `SugarSS`, type `markup`, language_id `826404698`.

Read SugarSS and serialize the content declaration to CSS.

## Toolchain and reproduction

Official sugarss compiler/parser, 5.0.2. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Original SugarSS and PostCSS parsers, versions logged.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
npm install --prefix .tools sugarss postcss; node verify.cjs .tools build
```

Expected result: Hello, World! in the conforming result, according to the described scope.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The authentic parser produces an AST content declaration with the exact value; PostCSS serializes valid CSS. Scope: compiled model/style.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://github.com/postcss/sugarss](https://github.com/postcss/sugarss)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.sss` | [hello.sss](hello.sss) verified |
