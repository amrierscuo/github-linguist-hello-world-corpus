# #230 GEDCOM

Voice and canonical order of the `reference/languages.yml` of the corpus.Sources and fixtures are original.

## Goal

Analyze a GEDCOM 5.5.1 and recover a NOTE with Hello, World! value.

HEAD declares version, format and UTF-8; the top-level NOTE has an identifier and TRLR ends the document. The verification uses Parser.parse_file(strict=True) from the original library and checks the resulting NOTE. It is not a complete validation of all the genealogical rules of the standard.

## Toolchain and reproduction

python-gedcom 1.1.0, CPython 3.13.9

Commands in the example folder with the tools available in PATH. Use a temporary copy for build and output; test dependencies are isolated in work.

```text
python verify.py
```

## Expected result and status

PASS: GEDCOM NOTE = Hello, World!; exit 0.

Artifact created: yes. syntax verified: yes. behavior verified: yes.

The `verification/toolchain.json` log records provenance and versions, SHA-256 of sources, actual commands, exit/stdout/stderr and test scope.

## Primary sources

- https://gedcom.io/specifications/ged551.pdf
- https://github.com/nickreynke/python-gedcom

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.ged` | [hello.ged](hello.ged) verified |
