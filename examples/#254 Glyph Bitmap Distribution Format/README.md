# #254 Glyph Bitmap Distribution Format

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

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.bdf` | [hello.bdf](hello.bdf) verified |
