# 0135 Component Pascal: variant `.cps`

Role: Textual alias of the same format and the same program/dataset as the original model.

Variant type: **alias**. Byte-identical copy of examples/#135 Component Pascal/Hello.cp

Byte-identical copy of the stated model: byte equality is not equivalent to a new toolchain test on the new suffix.

## Verification command or procedure

From the variant directory, except for explicit references to the model. `<output>`
indicates an external temporary directory; dependencies and compiled products are not
part of the deliverable.

```text
BlackBox Component Builder: import the hello.cps source and invoke the exported command of the original module.
```

Expected result: Module compiled; command Hello.Say available; log with Hello, World! and a newline.

## Status

Artifact: **created**.
syntax: **not verified**. behavior: **not verified**.
No positive flag is inherited from the main sample or another suffix.
Checking only the bytes or metadata does not establish parsing or execution.

Remaining requirements:
- The variant has not yet been checked with the native toolchain indicated.

## Primary sources

- [https://blackboxframework.org/](https://blackboxframework.org/)
- [https://github.com/BlackBoxCenter/blackbox](https://github.com/BlackBoxCenter/blackbox)
- [https://www.oberon.ch/pdf/CP-Lang.pdf](https://www.oberon.ch/pdf/CP-Lang.pdf)
- [https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml](https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml)
