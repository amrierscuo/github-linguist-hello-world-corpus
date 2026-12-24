# #213 Fluent

Canonical entry `Fluent`, type `programming`, language_id `206353404`.

Parse the Fluent localization message and render Hello, World! with a name variable; also check Reader.

## Toolchain and reproduction

Official Mozilla Fluent syntax AST and runtime bundle, @fluent/syntax 0.19.0; @fluent/bundle 0.19.1; v22.20.0. Test environment: **Windows x64**.

Node.js 22.20.0 and official Mozilla Fluent packages pinned to the specified versions. .tools is placed in a work copy.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
npm install --prefix .tools @fluent/syntax@0.19.0 @fluent/bundle@0.19.1; node verify.cjs .tools hello.ftl
```

Expected result: World greeting and Reader check correct; PASS.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The official parser must produce zero Junk; FluentBundle receives a FluentResource and checks errors and parametric rendering. useIsolating=false makes the textual comparison explicit. This .ftl is Fluent localization.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final location of the
sources verified in staging. Tool availability checks alone do not establish parsing
or execution. Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://projectfluent.org/](https://projectfluent.org/)
- [https://github.com/projectfluent/fluent.js](https://github.com/projectfluent/fluent.js)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.ftl` | [hello.ftl](hello.ftl) verified |
