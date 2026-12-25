# #230 GEDCOM

## Verification status

Syntax and behavior: **verified** on December 24, 2026 with FamilySearch gedcom5-java 1.14.0.

## Official run on December 24, 2026

FamilySearch owns the GEDCOM standard and publishes this Java library for version 5.5.1. A short test program in the [check script](../../tools/official/230.sh) read the unchanged file with it:

```text
$ java Check.java hello.ged
GEDCOM 5.5.1, LINEAGE-LINKED
note N1: Hello, World!
```

In a copy whose note had no level number, the library found no such note. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726783156) and [commands, output and SHA-256](verification/native_20261224_official.json).

Limit:

- The library reads files with some tolerance and gave no error message for the broken copy. It does not check every rule of the standard.

## Reference run on October 8, 2026 (unofficial, not counted)

python-gedcom 1.1.0, an independent parser, read the same note. [Evidence](verification/toolchain.json).

<details>
<summary>Earlier instructions and evidence</summary>

Entry and canonical order of the corpus's `reference/languages.yml`. Sources and fixtures are original.

## Goal

Parse a GEDCOM 5.5.1 and retrieve a NOTE with the value Hello, World!.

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

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.ged` | [hello.ged](hello.ged) verified |
