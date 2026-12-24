# 0197 Euphoria: variant `.e`

Role: Includable Euphoria source; the plain body remains valid as a .e unit.

Variant type: **alias**. Byte-identical copy of examples/#197 Euphoria/hello.ex

Byte-identical copy of the stated model: byte equality is not equivalent to a new toolchain test on the new suffix.

## Verification command or procedure

From the variant directory, except for explicit references to the model. `<output>`
indicates an external temporary directory; dependencies and compiled products are not
part of the deliverable.

```text
eui hello.e
```

Expected result: exact stdout `Hello, World!\n`, exit code 0.

## Status

Artifact: **created**.
syntax: **not verified**. behavior: **not verified**.
No positive flag is inherited from the main sample or another suffix.
Checking only the bytes or metadata does not establish parsing or execution.

Remaining requirements:
- The variant has not yet been checked with the native toolchain indicated.

## Primary sources

- [https://openeuphoria.org/wiki/view/tutHelloWorld.wc](https://openeuphoria.org/wiki/view/tutHelloWorld.wc)
- [https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml](https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml)
