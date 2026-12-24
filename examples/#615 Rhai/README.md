# #615 Rhai

Canonical entry `Rhai`, type `programming`, language_id `713228814`.

Compile a Rhai AST and capture the string actually emitted by print.

## Toolchain and reproduction

Authentic Rhai Engine in original Rust/Cargo toolchain — Rhai 1.26.1; cargo 1.90.0 (840b83a10 2025-07-30). Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Authentic official Rhai 1.26.1 and Rust/Cargo 1.90.0. The original Rust host and Cargo.lock ensure reproducible dependencies; targets and caches are only in work.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
cargo run --locked --quiet -- hello.rhai
```

Expected result: Hello, World! in the output or in the conforming data, according to the described scope.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

Engine.compile_file reads the script, eval_ast runs it, the on_print callback collects the result and compares it exactly. No substitute interpreter.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://rhai.rs/book/engine/hello-world.html](https://rhai.rs/book/engine/hello-world.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.rhai` | [hello.rhai](hello.rhai) verified |
