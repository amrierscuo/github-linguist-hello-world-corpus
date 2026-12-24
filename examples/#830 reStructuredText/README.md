# #830 reStructuredText

## Latest recorded verification

Latest extension checks:
- `.rest`: Docutils: original AST and HTML5 renderer preserve exact paragraph and inline emphasis. [Evidence](verification/native_20261104_followup_2e72657374.json).
- `.rest.txt`: Docutils: original AST and HTML5 renderer preserve exact paragraph and inline emphasis. [Evidence](verification/native_20261104_followup_2e726573742e747874.json).
- `.rst.txt`: Docutils: original AST and HTML5 renderer preserve exact paragraph and inline emphasis. [Evidence](verification/native_20261104_followup_2e7273742e747874.json).

Parse and render reStructuredText to HTML with emphasis.

## Toolchain

CPython3.13.9; Docutils0.23

## Procedure

pip install docutils; python verify.py

## Expected result

Hello, World!

## Status

syntax and behavior verified.

The Doctree and HTML5 writer are those of the original Docutils; the paragraph text and the strong greeting are compared.

Real check 2026-10-08T13:48:50.865932+00:00: [log](verification/result.json).
The log includes SHA-256 of sources/checker, versions, commands, exit codes, stdout/stderr and the scope of the check.

## Primary sources

- [https://docutils.sourceforge.io/docs/ref/rst/restructuredtext.html](https://docutils.sourceforge.io/docs/ref/rst/restructuredtext.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.rst` | [hello.rst](hello.rst) verified |
| `.rest` | [hello.rest](variants/rest-90077caa/hello.rest) syntax and behavior verified |
| `.rest.txt` | [hello.rest.txt](variants/rest-txt-4f6501d2/hello.rest.txt) syntax and behavior verified |
| `.rst.txt` | [hello.rst.txt](variants/rst-txt-05b28309/hello.rst.txt) syntax and behavior verified |