# #039 AsciiDoc

Convert the AsciiDoc document with title Greeting and a paragraph Hello, World! to HTML keeping the paragraph text.

## File

- `hello.adoc`
- `check.cjs`
- `package.json`

## Toolchain and verification

Node.js v22.20.0; @asciidoctor/core 4.1.1 (Asciidoctor.js).

From the example directory:

```sh
npm install
node check.cjs
```

`package.json` pins `@asciidoctor/core` to 4.1.1. The checker uses `await`
for parsing and conversion, as required by API v4. It checks the structure
of the document and the HTML result; `MemoryLogger` captures diagnostics.
The HTML is checked in memory and is not saved as an additional artifact.

## Expected result

Title Greeting, exactly one paragraph Hello, World!, HTML contains <p> Hello, World! </p>, zero diagnostics and exit 0.

## State of the test

syntax verified. behavior verified.

Parsing and HTML conversion actually executed with the v4 asynchronous API. Derived HTML checked in memory; no .build file delivered.

Actual Windows x64 test of 2026-10-08T11:01:56.068379+00:00: [log](verification/result.json).
The log includes the SHA-256 hash of the source, observed versions, commands, exit codes, stdout and stderr.

## Primary sources

- [https://docs.asciidoctor.org/asciidoc/latest/](https://docs.asciidoctor.org/asciidoc/latest/)
- [https://docs.asciidoctor.org/asciidoctor.js/latest/setup/migration-guide/](https://docs.asciidoctor.org/asciidoctor.js/latest/setup/migration-guide/)
- [https://docs.asciidoctor.org/asciidoctor.js/3.0/processor/logging-api/](https://docs.asciidoctor.org/asciidoctor.js/3.0/processor/logging-api/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.asciidoc` | [hello.asciidoc](variants/ext-asciidoc-2e6173636969646f63/hello.asciidoc) syntax and behavior verified |
| `.adoc` | [hello.adoc](hello.adoc) verified |
| `.asc` | [hello.asc](variants/ext-asc-2e617363/hello.asc) syntax and behavior verified |

## Additional extension verification

- `.asciidoc`: verified on November 4, 2026. [Evidence](verification/native_20261104_039_variants_result.json).
- `.asc`: verified on November 4, 2026. [Evidence](verification/native_20261104_039_variants_result.json).
