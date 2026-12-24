# #342 Jison

Canonical entry `Jison`, type `programming`, language_id `284531423`.

Generate a Jison parser for a small greeting grammar and test it on valid and invalid inputs.

## Toolchain and reproduction

Official Jison grammar compiler/parser generator, jison 0.4.18. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Jison 0.4.18 and Node.js 22.20.0. hello.jison includes scanner, start symbol and behavior action; the generated JavaScript remains in build.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
npm install --prefix .tools jison@0.4.18; node verify.cjs .tools build
```

Expected result: Parser generated; inputs accepted/rejected as expected; result Hello, World!.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The authentic generator compiles the grammar and the actually generated parser reads Hello, World!, a variant with spaces and rejects Reader.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://github.com/zaach/jison](https://github.com/zaach/jison)
- [https://gerhobbelt.github.io/jison/docs/](https://gerhobbelt.github.io/jison/docs/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.jison` | [hello.jison](hello.jison) verified |
