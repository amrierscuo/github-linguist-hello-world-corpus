# #165 Dhall

Evaluate an interpolated Dhall Text value and obtain Hello, World! without a newline.

## Toolchain

Dhall 1.42.2

## Commands and procedure

dhall version; dhall type --file hello.dhall; dhall text --file hello.dhall

## Expected result

Type Text; export text returns exactly Hello, World!, exit 0.

## Status

syntax and behavior verified.

The official type checker and normalizer resolve target : Text and the interpolation. The source does not import network resources.

Actual verification of 2026-10-08T11:56:10.980886+00:00 on Windows x64: [log](verification/result.json).
Hashes of sources/checker, actual versions and commands, exit codes, stdout/stderr and test limits are in the log.

## Primary sources and format reference

- [https://docs.dhall-lang.org/tutorials/Getting-started_Generate-JSON-or-YAML.html](https://docs.dhall-lang.org/tutorials/Getting-started_Generate-JSON-or-YAML.html)
- [https://github.com/dhall-lang/dhall-haskell/releases/tag/1.42.2](https://github.com/dhall-lang/dhall-haskell/releases/tag/1.42.2)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.dhall` | [hello.dhall](hello.dhall) verified |
