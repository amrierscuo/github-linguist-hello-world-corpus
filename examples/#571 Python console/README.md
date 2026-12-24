# #571 Python console

Execute a Python console transcript with doctest.

## Toolchain

CPython Python 3.13.9

## Procedure

python verify.py

## Expected result

2 tests passed; Hello, World! corresponds to the expected output.

## Status

syntax and behavior verified.

The original doctest reads the >>> prompt and performs both instructions, comparing the output.

Real check 2026-10-08T13:17:20.095478+00:00: [log](verification/result.json).
The log includes SHA-256 of sources/checker, versions, commands, exit codes, stdout/stderr and the scope of the check.

## Primary sources

- [https://docs.python.org/3/library/doctest.html](https://docs.python.org/3/library/doctest.html)
