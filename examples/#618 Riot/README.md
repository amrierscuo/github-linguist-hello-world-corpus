# #618 Riot

Canonical entry `Riot`, type `markup`, language_id `878396783`.

Compile and render a parametric Riot component.

## Toolchain and reproduction

Official Riot component compiler and official SSR runtime, 9.4.6 / SSR 9. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Riot compiler 9.4.6 and official SSR 9, precise versions in the log; Node 22.20.0.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
npm install --prefix .tools @riotjs/compiler@9.4.6 @riotjs/ssr@9; node verify.cjs .tools build
```

Expected result: Hello, World! in the output or in the conforming data, according to the described scope.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The real compiler emits ESM, SSR mounts/renders World and Reader with the exact p result. The verified goal is server rendering; no browser required.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://riot.js.org/compiler/](https://riot.js.org/compiler/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.riot` | [corpus-greeting.riot](corpus-greeting.riot) verified |
