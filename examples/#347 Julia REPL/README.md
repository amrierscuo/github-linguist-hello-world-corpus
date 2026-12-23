# #347 Julia REPL

Canonical entry `Julia REPL`, type `programming`, language_id `220689142`.

Record a real Julia REPL session with prompt, assignment value, greeting and exit printing.

## Toolchain and reproduction

Official Julia native runtime and actual terminal REPL, julia version 1.13.1. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Official Julia 1.13.1 and pywinpty already present on Windows. The helper uses a ConPTY terminal with no visible window, TERM=dumb and an isolated depot. repl-input.txt contains the original commands; replay.jl is an auxiliary batch form of the same greeting.

Comando/procedura from the directory of the example, unless explicit indications:

```text
python verify_repl.py <julia.exe> build; oppure julia --startup-file=no --history-file=no --color=no --banner=no e digitare le righe di repl-input.txt
```

Expected result: Prompt julia>, "World", Hello, World!, prompt exit(); PASS of the true session.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

hello.julia-repl.txt is the actually captured transcript, distinct from the normal Julia source. The log keeps the raw terminal output; the transcript only removes VT/cursor controls, normalizes CRLF and blank lines, and omits the terminal notice before the first prompt. The check requires prompt, value "World", print and exit 0.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://docs.julialang.org/en/v1/stdlib/REPL/](https://docs.julialang.org/en/v1/stdlib/REPL/)
- [https://docs.julialang.org/en/v1/manual/command-line-interface/](https://docs.julialang.org/en/v1/manual/command-line-interface/)
- [https://github.com/andfoy/pywinpty](https://github.com/andfoy/pywinpty)
