# #781 X PixMap

Canonical entry and order from reference/languages.yml. The source and fixtures are original.

## Goal

Read an XPM raster that visually shows Hello, World!.

The greeting string is drawn in the pixels, not in a comment. Pillow decoded the file82× 9; the assistant then inspected the original preview enlarged with nearest-neighbor and read Hello, World!.

## Toolchain and reproduction

Pillow12.3.0 original XPM decoder

Commands from the example folder; use tools installed in PATH and a temporary copy for build/output. The test dependencies are isolated in work.

```text
python verify.py
```

## Expected result and status

Image with black Hello, World! glyphs on a white background; preview only in the temporary build.

Artifact created: yes. syntax verified: yes. behavior verified: yes.

The verification/toolchain.json log records SHA-256 of the sources, provenance and versions, actual commands, exit/stdout/stderr and test scope.

## Primary sources

- https://www.x.org/docs/XPM/xpm.pdf

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.xpm` | [hello.xpm](hello.xpm) verified |
| `.pm` | [hello.pm](variants/pm-c810ce30/hello.pm) created; verification pending |
