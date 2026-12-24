# 0199 F*: variant `.fsti`

Role: F* signature of the main function, with an FST implementation of the same name.

Type: **adapted**. Departure model: examples/#199 F variable/ Hello.fst; adapted/original content for this suffix.

Original variant adapted to the role of the suffix; the existing main files are not modified. No verification is inherited from the model.

## Verification command or procedure

From the variant directory, except for explicit references to the model. `<output>`
indicates an external temporary directory; dependencies and compiled products are not
part of the deliverable.

```text
original F*: typecheck Hello.fsti and Hello.fst; extract and invoke Hello.main().
```

Expected result: Hello, World!

## Status

Artifact: **created**.
syntax: **not verified**. behavior: **not verified**.
No positive flag is inherited from the main sample or another suffix.
Checking only the bytes or metadata does not establish parsing or execution.

Remaining requirements:
- The variant has not yet been checked with the native toolchain indicated.

## Primary sources

- [https://fstar-lang.org/tutorial/book/part1/part1_getting_off_the_ground.html](https://fstar-lang.org/tutorial/book/part1/part1_getting_off_the_ground.html)
- [https://github.com/FStarLang/FStar/blob/master/ulib/FStar.IO.fsti](https://github.com/FStarLang/FStar/blob/master/ulib/FStar.IO.fsti)
- [https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml](https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml)
- [https://fstar-lang.org/tutorial/book/part1/part1_modules.html](https://fstar-lang.org/tutorial/book/part1/part1_modules.html)
