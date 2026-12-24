# #200 FIGlet Font

Parse an original one-line FIGlet font and render Hello, World! while keeping the individual glyphs.

Canonical type `data`, language_id `686129783`.

Suggested toolchain: Python 3 and pyfiglet.

From the example directory:

```sh
python verify.py
```

Expected result: font loaded, height 1, exact rendering `Hello, World!\n`.

The glyphs and the font comment are original: no external font is redistributed. There are the 95 mandatory ASCII characters and the seven German characters required by the format; full-width layout without smushing.

Recorded status: syntax verified; behavior verified. Toolchain: Python 3.13.9 + pyfiglet 1.0.4. See [log](verification/verification.log).

Sources for the language/format and original implementations:

- [FIGfont — original specification](https://github.com/cmatsuoka/figlet/blob/master/figfont.txt)
- [pyfiglet — parser and renderer](https://github.com/pwaller/pyfiglet)

Install the dependencies in a separate directory:

```sh
python -m pip install pyfiglet==1.0.4
```

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.flf` | [greeting.flf](greeting.flf) verified |
