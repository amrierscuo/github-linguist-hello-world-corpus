# #200 FIGlet Font

## Verification status

Syntax and behavior: **verified** on December 24, 2026 with FIGlet 2.2.5.

## Official run on December 24, 2026

FIGlet is the program the font format was made for. It drew the greeting with the unchanged font:

```text
$ figlet -w 200 -d . -f greeting 'Hello, World!'
Hello, World!
```

A copy with another signature on its first line was refused: Not a FIGlet 2 font file. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726783156) and [commands, output and SHA-256](verification/native_20261224_official.json).

Limit:

- Spaces at the end of the line were left out of the comparison.

## Reference run on October 8, 2026 (unofficial, not counted)

pyfiglet 1.0.4, an independent Python version, drew the same line. [Evidence](verification/verification.log).

<details>
<summary>Earlier instructions and evidence</summary>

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

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.flf` | [greeting.flf](greeting.flf) verified |
