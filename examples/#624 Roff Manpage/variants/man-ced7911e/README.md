# 0624: Roff Manpage: `.man`

## Latest recorded verification

**Syntax and behavior verified** for `.man`. Native groff rendered the exact variant using its plain, man, mdoc, me or ms input as recorded; the rendered text contains Hello, World!. Macro includes were loaded natively when present. No GUI renderer was used. [Recorded evidence](../../verification/native_20261105_batch_2e6d616e.json).

Original man page of section 1; .in is a static template without replacements.

Origin: original example written for the role of this suffix.

Main artifact: `hello.man`.

Planned check, from the variant folder:

```text
groff -Tascii -man hello.man
```

Expected result: formatted text containing Hello, World!

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://www.gnu.org/software/groff/manual/groff.html](https://www.gnu.org/software/groff/manual/groff.html)
