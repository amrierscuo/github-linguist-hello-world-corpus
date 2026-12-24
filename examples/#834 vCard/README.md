# #834 vCard

Read an original vCard with CRLF and preserve FN in the roundtrip.

## Toolchain

CPython3.13.9; vobject0.9.9

## Procedure

pip install vobject; python verify.py

## Expected result

Hello, World!

## Status

syntax and behavior verified.

Real CRLF and escaped comma; the name and the example.invalid address are illustrative. Authentic vobject parser, no address book imported.

Real check 2026-10-08T13:48:50.935305+00:00: [log](verification/result.json).
The log includes SHA-256 of sources/checker, versions, commands, exit codes, stdout/stderr and the scope of the check.

## Primary sources

- [https://www.rfc-editor.org/rfc/rfc2426](https://www.rfc-editor.org/rfc/rfc2426)
- [https://vobject.readthedocs.io/latest/](https://vobject.readthedocs.io/latest/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.vcf` | [hello.vcf](hello.vcf) verified |
