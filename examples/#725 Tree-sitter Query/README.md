# #725 Tree-sitter Query

Compile a Tree-sitter query and capture the greeting string from the real Python AST.

## Toolchain

CPython3.13.9; tree-sitter0.26.0/tree-sitter-python0.25.0

## Procedure

pip install tree-sitter tree-sitter-python; python verify.py

## Expected result

Hello, World!

## Status

syntax and behavior verified.

The parser and the QueryCursor engine are the original ones; the capture of the caller and of the string is checked.

Real check 2026-10-08T13:30:04.904502+00:00: [log](verification/result.json).
The log includes SHA-256 of sources/checker, versions, commands, exit codes, stdout/stderr and the scope of the check.

## Primary sources

- [https://tree-sitter.github.io/tree-sitter/using-parsers/queries/1-syntax.html](https://tree-sitter.github.io/tree-sitter/using-parsers/queries/1-syntax.html)
- [https://tree-sitter.github.io/py-tree-sitter/](https://tree-sitter.github.io/py-tree-sitter/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.scm` | [hello.scm](hello.scm) verified |
