# #261 Go Workspace

Canonical entry `Go Workspace`, type `data`, language_id `934546256`.

Define a Go workspace with two local modules: app imports greeting and prints its result.

## Toolchain and reproduction

Official Go toolchain workspace loader and compiler, go version go1.27.1 windows/amd64. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Go 1.27.1 portable Windows x64. go.work lists app and greeting; app requires example.org/corpus/greeting v0.0.0. The workspace resolves that dependency to the local directory. The test uses GOPROXY=off, GOSUMDB=off, GOTOOLCHAIN=local and caches under work.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
go work edit -json; go run ./app
```

Expected result: Workspace with two Use; program exit 0 and exact stdout Hello, World!.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The true Go loader analyzes go.work and the compiler builds both modules before execution. No replace or downloaded module is necessary.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://go.dev/doc/tutorial/workspaces](https://go.dev/doc/tutorial/workspaces)
- [https://go.dev/ref/mod#workspaces](https://go.dev/ref/mod#workspaces)
