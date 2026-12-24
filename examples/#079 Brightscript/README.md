# #079 Brightscript

Canonical entry from the corpus's `reference/languages.yml`. The reference and its order remain unchanged. The source was written for this example.

## Verification status

Syntax and behavior: **pending**. A Roku device, the official toolchain, has not run this sample. Since 2026-12-17 the corpus counts only a language's official or reference toolchain as verification. The the brs 0.45.0 community interpreter run recorded below used an independent, unofficial implementation, so it is kept as reference evidence and is not counted (reopened on 2026-12-18).

## Goal

Run sub main and print Hello, World! in the BrightScript language.

The Linguist canonical entry is Brightscript. The code uses the Roku BrightScript language; the actual test runs through brs in Node, without Roku device hardware or APIs.

## Toolchain and reproduction

brs 0.45.0, original community BrightScript interpreter; Node.js 22.20.0

Command from the example folder, with the toolchain indicated available in the PATH. Run the build in a temporary copy to keep the generated files out of the corpus.

```text
brs hello.brs
```

## Expected result and status

exact stdout Hello, World! followed by newline; exit 0.

Artifact created: yes. syntax verified: no. behavior verified: no (only an unofficial brs reference run).

The `verification/toolchain.json` log records actual commands, versions/origin of the toolchain, exit codes, stdout/stderr and SHA-256 of the tested sources.

## Primary sources

- https://github.com/sjbarag/brs
- https://developer.roku.com/docs/references/brightscript/language/expressions-variables-types.md

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.brs` | [hello.brs](hello.brs) created; verification pending (unofficial reference run only) |
