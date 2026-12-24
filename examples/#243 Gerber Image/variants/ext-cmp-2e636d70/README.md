# 0243 Gerber Image: variant `.cmp`

Role: Conventional Gerber RS-274X alias: same vector image, not Excellon/NC. The suffix is not used to claim functions or completeness of a PCB board; the Linguist .ncl sample contains the same RS-274X grammar.

Variant type: **alias**. Byte-identical copy of examples/#243 Gerber Image/hello.gbr

Byte-identical copy of the stated model: byte equality is not equivalent to a new toolchain test on the new suffix.

## Verification command or procedure

From the variant directory, except for explicit references to the model. `<output>`
indicates an external temporary directory; dependencies and compiled products are not
part of the deliverable.

```text
original PyGerber: load hello.cmp as Gerber RS-274X, render and visually verify Hello, World!.
```

Expected result: Parser with no errors; the PNG reads Hello, World! with comma and exclamation mark.

## Status

Artifact: **created**.
syntax: **not verified**. behavior: **not verified**.
No positive flag is inherited from the main sample or another suffix.
Checking only the bytes or metadata does not establish parsing or execution.

Remaining requirements:
- The variant has not yet been checked with the native toolchain indicated.

## Primary sources

- [https://www.ucamco.com/en/gerber/downloads](https://www.ucamco.com/en/gerber/downloads)
- [https://github.com/Argmaster/pygerber](https://github.com/Argmaster/pygerber)
- [https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml](https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml)
