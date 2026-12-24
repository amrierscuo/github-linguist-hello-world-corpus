# #346 Julia

Canonical entry `Julia`, type `programming`, language_id `184`.

Run a Julia source that concatenates the greeting through the println arguments.

## Toolchain and reproduction

Official Julia native runtime, julia version 1.13.1. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Official portable Julia 1.13.1 Windows x64. The archive is verified against the SHA-256 from the official versions.json. JULIA_DEPOT_PATH is isolated in the working directory.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
julia --startup-file=no --history-file=no hello.jl
```

Exit 0; exact greeting followed by newline.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The native runtime reads and runs the real .jl source and stdout is compared exactly. The Julia REPL entry separately records the prompt and the interactive display.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://docs.julialang.org/en/v1/manual/command-line-interface/](https://docs.julialang.org/en/v1/manual/command-line-interface/)
- [https://docs.julialang.org/en/v1/manual/strings/](https://docs.julialang.org/en/v1/manual/strings/)
- [https://julialang-s3.julialang.org/bin/versions.json](https://julialang-s3.julialang.org/bin/versions.json)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.jl` | [hello.jl](hello.jl) verified |
