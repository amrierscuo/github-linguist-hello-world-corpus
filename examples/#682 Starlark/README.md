# #682 Starlark

Canonical entry `Starlark`, type `programming`, language_id `960266174`.

Evaluate a parametric Starlark function and check print and Reader.

## Toolchain and reproduction

Authentic Google Starlark Go Evaluator, go.starlark.net v0.0.0-20261005163335-bcb1a1a55bf9; go version go1.27.1 windows/amd64. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Original Google Starlark Go implementation, exact version in go.mod / go.sum; official go 1.27.1.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
go run verify.go hello.star
```

Expected result: Hello, World! in the conforming result, according to the described scope.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

ExecFile compiles/runs the real file; starlark.Call invokes greet with Reader and verifies the value. Cache/build are in work.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://github.com/google/starlark-go](https://github.com/google/starlark-go)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.bzl` | [hello.bzl](variants/bzl-54e0179a/hello.bzl) created; verification pending |
| `.star` | [hello.star](hello.star) verified |
