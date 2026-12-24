# #298 Hurl

Entry and canonical order of the corpus's `reference/languages.yml`. Sources and fixtures are original.

## Goal

Run a Hurl file that asserts HTTP200 and body Hello, World! on a loopback server.

hello.hurl contains a GET request, expected status and body assertion. The original fixture starts an HTTPServer only on 127.0.0.1 with an ephemeral port; it invokes the real Hurl with --test and --variable port, disables proxies and shuts down server, socket and thread in finally.

## Toolchain and reproduction

Hurl8.0.1 Windows x64, libcurl8.17.0-DEV; CPython3.13.9

Commands in the example folder with the tools available in PATH. Use a temporary copy for build and output; test dependencies are isolated in work.

```text
python verify.py
```

## Expected result and status

1 file/request succeeded, exact body Hello, World!, followed by CLEANUP; exit 0.

Artifact created: yes. syntax verified: yes. behavior verified: yes.

The `verification/toolchain.json` log records provenance and versions, SHA-256 of sources, actual commands, exit/stdout/stderr and test scope.

## Primary sources

- https://hurl.dev/docs/asserting-response.html
- https://hurl.dev/docs/running-tests.html
- https://github.com/Orange-OpenSource/hurl/releases/tag/8.0.1

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.hurl` | [hello.hurl](hello.hurl) verified |
