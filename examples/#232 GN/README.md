# #232 GN

Entry and canonical order of the corpus's `reference/languages.yml`. Sources and fixtures are original.

## Goal

Evaluate a GN build and have greeting.txt produced by a real Ninja action.

.gn selects the original buildconfig and the Python interpreter for actions. BUILD.gn defines a minimal toolchain with stamp and one action. hello.py is a fixture that writes the required output. The verification goes through GN and Ninja, it does not run the fixture on its own.

## Toolchain and reproduction

GN 1000 (03d10f1), Ubuntu package generate-ninja; Ninja 1.11.1; Python 3.12.3

Commands in the example folder with the tools available in PATH. Use a temporary copy for build and output; test dependencies are isolated in work.

```text
gn gen out
```

```text
ninja -C out greeting
```

## Expected result and status

The real action produces out/gen/greeting.txt exactly Hello, World! followed by newline; exit 0.

Artifact created: yes. syntax verified: yes. behavior verified: yes.

The `verification/toolchain.json` log records provenance and versions, SHA-256 of sources, actual commands, exit/stdout/stderr and test scope.

## Primary sources

- https://gn.googlesource.com/gn/+/main/docs/quick_start.md
- https://gn.googlesource.com/gn/+/main/docs/reference.md
- https://ninja-build.org/manual.html

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.gn` | [.gn](.gn), [BUILD.gn](BUILD.gn), [BUILDCONFIG.gn](BUILDCONFIG.gn) verified |
| `.gni` | [hello.gni](variants/ext-gni-2e676e69/hello.gni) created; verification pending |
