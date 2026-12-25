# #254 Glyph Bitmap Distribution Format

## Verification status

Syntax and behavior: **verified** on December 24, 2026 with X.Org bdftopcf 1.1 and X server 21.1.12.

## Official run on December 24, 2026

The X Window System uses this format for its bitmap fonts. X.Org's bdftopcf compiled the unchanged font, a virtual X server offered it, and X.Org's xmessage drew the greeting with it:

```text
$ bdftopcf -o hello.pcf hello.bdf
$ xmessage -fn -corpus-original-medium-r-normal--7-70-72-72-c-60-iso10646-1 -buttons '' 'Hello, World!'
```

A copy with a misspelled BITMAP line was refused: missing 'BITMAP'. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726783156) and [commands, output and SHA-256](verification/native_20261224_official.json).

Limit:

- The picture is enlarged four times, without smoothing.

![Hello, World! drawn with the font in an X.Org xmessage window](verification/native_20261224_official.png)

Complete xmessage window, enlarged four times without smoothing. xmessage and the X server are X.Org programs under the MIT License.

## Reference run on October 8, 2026 (unofficial, not counted)

FreeType, an independent font library, drew the same letters. [Evidence](verification/result.json).

<details>
<summary>Earlier instructions and evidence</summary>

Load an original BDF font and rasterize all the characters of Hello, World!.

## Toolchain

Python 3.13.9; freetype-py 2.5.1 genuine FreeType rasterizer

## Commands and procedure

python -m pip install -r requirements.txt; python verify.py build/hello.png

## Expected result

FreeType loads BDF; each string character has a correct 5 × 7 bitmap; the PNG reads greeting.

## Status

syntax and behavior verified.

hello.bdf defines ten original 5×7 glyphs, including space and punctuation. glyphs.json spells out the drawing for comparison. The FreeType BDF driver returns the real bitmaps, compared pixel by pixel for each letter; the result was also inspected. No font redistributed; derived PNG only in work.

Actual verification of 2026-10-08T12:15:39.471165+00:00 on Windows x64: [log](verification/result.json).
The log keeps the SHA-256 of sources and checker, the actual versions and commands, exit codes, stdout/stderr and test limits.

## Primary sources

- [https://www.x.org/releases/X11R7.0/doc/PDF/bdf.pdf](https://www.x.org/releases/X11R7.0/doc/PDF/bdf.pdf)
- [https://freetype.org/freetype2/docs/reference/ft2-bdf_fonts.html](https://freetype.org/freetype2/docs/reference/ft2-bdf_fonts.html)
- [https://github.com/rougier/freetype-py](https://github.com/rougier/freetype-py)

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.bdf` | [hello.bdf](hello.bdf) verified |
