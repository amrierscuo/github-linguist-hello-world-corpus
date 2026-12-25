# #732 Typst

Typeset the Typst greeting and read the text of the produced PDF.

## Toolchain

typst 0.15.1 (9dfd3a08); pypdf6.9.2

## Procedure

typst compile hello.typ build/hello.pdf; python verify.py build/hello.pdf

## Expected result

Hello, World!

## Status

syntax and behavior verified.



Real check 2026-10-08T13:30:07.268985+00:00: [log](verification/result.json).
The log includes SHA-256 of sources/checker, versions, commands, exit codes, stdout/stderr and the scope of the check.

## Screenshot

![Screenshot of the Typst sample](verification/screenshot_20261224.png)

Complete page, typeset by Typst 0.15.1 at the size that the sample sets. The recorded test ran on Windows and made a PDF file.

The image contains only this project's page. Typst is distributed under the Apache License 2.0. The font is Libertinus Serif, SIL Open Font License 1.1. The image is excluded from the project's MIT License. [Typst](https://typst.app/).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/732.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726784585), [record with versions and SHA-256](verification/screenshot_20261224.json).

## Primary sources

- [https://typst.app/docs/tutorial/](https://typst.app/docs/tutorial/)
- [https://typst.app/docs/reference/text/](https://typst.app/docs/reference/text/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.typ` | [hello.typ](hello.typ) verified |
