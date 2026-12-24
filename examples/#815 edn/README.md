# #815 edn

Read an EDN map with a keyword and a greeting string.

## Toolchain

CPython3.13.9; edn-format0.8.0

## Procedure

pip install edn-format; python verify.py

## Expected result

Hello, World!

## Status

syntax and behavior verified.

Authentic community EDN parser; the checker reads real keywords and does not use a parser written for the corpus.

Real check 2026-10-08T13:38:34.791457+00:00: [log](verification/result.json).
The log includes SHA-256 of sources/checker, versions, commands, exit codes, stdout/stderr and the scope of the check.

## Primary sources

- [https://github.com/edn-format/edn](https://github.com/edn-format/edn)
- [https://github.com/swaroopch/edn_format](https://github.com/swaroopch/edn_format)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.edn` | [hello.edn](hello.edn) verified |
