# #781 X PixMap

## Verification status

Syntax and behavior: **verified** on December 24, 2026 with libXpm 3.5.17.

## Official run on December 24, 2026

libXpm is the format's own library, now kept by X.Org. Its cxpm program accepted the unchanged file, and its sxpm program drew it on a virtual X display:

```text
$ cxpm hello.xpm
$ sxpm hello.xpm
```

A copy with a letter in place of the height was refused: Invalid XPM file. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726783156) and [commands, output and SHA-256](verification/native_20261224_official.json).

Limit:

- The picture is enlarged eight times, without smoothing.

![The image drawn by sxpm: Hello, World! in black on white](verification/native_20261224_official.png)

Complete image as sxpm of libXpm drew it, enlarged eight times without smoothing. It shows only this project's sample.

## Reference run on October 8, 2026 (unofficial, not counted)

Pillow 12.3.0, an independent image library, read the same image. [Evidence](verification/toolchain.json).

<details>
<summary>Earlier instructions and evidence</summary>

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

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.xpm` | [hello.xpm](hello.xpm) verified |
| `.pm` | [hello.pm](variants/pm-c810ce30/hello.pm) created; verification pending |
