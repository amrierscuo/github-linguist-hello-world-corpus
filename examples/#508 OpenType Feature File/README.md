# #508 OpenType Feature File

## Verification status

Syntax and behavior: **verified** on December 24, 2026 with Adobe AFDKO 5.0.1.

## Official run on December 24, 2026

Adobe wrote the specification of the format, and its Font Development Kit for OpenType compiles it. makeotf added the unchanged file to an empty font made by the [check script](../../tools/official/508.sh). The compiled font then had this full name (name 4):

```text
$ makeotf -overrideMenuNames -f base.pfa -ff hello.fea -o out.otf
3 4 Hello, World!
```

A copy without the end of its name table was refused with exit code 2. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726783156) and [commands, output and SHA-256](verification/native_20261224_official.json).

Limits:

- The greeting is the full name of the font. The font has no drawn letters.
- makeotf takes a full name from a feature file only with the option -overrideMenuNames.

## Reference run on October 8, 2026 (unofficial, not counted)

feaLib of fontTools 4.66.1, an independent compiler, wrote the same name. [Evidence](verification/result.json).

<details>
<summary>Earlier instructions and evidence</summary>

Compile an OpenType Feature File declaration into the name table of a font.

Canonical type `data`, language_id `374317347`.

Suggested toolchain: Python and fontTools feaLib.

From the example directory:

```sh
python verify.py
```

Expected result: name ID 4 built by the compiler and equal to the greeting.

The greeting is the full font name; the fixture does not claim to be a font with drawn glyphs.

Recorded status: syntax verified; behavior verified. Toolchain: Python 3.13.9 + fontTools 4.66.1 feaLib. [Log](verification/result.json).

Sources:

- [fontTools feaLib](https://fonttools.readthedocs.io/en/latest/feaLib/index.html)
- [Adobe feature file specification](https://adobe-type-tools.github.io/afdko/OpenTypeFeatureFileSpecification.html)

Install the dependencies in a separate directory:

```sh
python -m pip install fonttools
```

Install the dependencies in a separate directory:

```sh
python -m pip install fonttools==4.66.1
```

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.fea` | [hello.fea](hello.fea) verified |
