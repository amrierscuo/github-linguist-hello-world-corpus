# #142 Csound Document

The canonical entry and order come from the corpus's `reference/languages.yml`. Sources and fixtures are original; any dumps or bundles come from the stated tools.

## Goal

Run a complete Csound document that includes options, orchestra and score.

hello.csd is the unified format with CsOptions, CsInstruments and CsScore. The runtime compiles the document and activates the instrument. The -n -d -m0 options do not require audio or devices; the Csound message is recorded on stderr. The plugin directory warning concerns optional plugins.

## Toolchain and reproduction

Csound 6.18, Ubuntu package 6.18.1+dfsg-1ubuntu4 x86_64

Commands in the example folder with the toolchain available in PATH. Use a temporary copy: databases, objects, audio and other test outputs do not belong in the corpus.

```text
csound hello.csd
```

## Expected result and status

Message Hello, World! followed by newline; 0 errors in performance and exit 0.

Artifact created: yes. syntax verified: yes. behavior verified: yes.

The `verification/toolchain.json` log records versions and provenance, SHA-256 of the source, actual commands, exit, stdout and stderr normalized.

## Primary sources

- https://csound.com/docs/manual/CommandUnifile.html
- https://csound.com/docs/manual/prints.html

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.csd` | [hello.csd](hello.csd) verified |
