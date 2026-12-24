# 0272 Groovy: variant `.gtpl`

## Recorded verification

**Syntax and behavior verified** on November 4, 2026. Execute unchanged Groovy source and unchanged GString/Simple template drivers. Aggregate .groovy preserves the prior unchanged main proof. [Evidence](../../verification/native_20261104_272_variants_result.json).

Role: Groovy SimpleTemplateEngine template, distinct from a .groovy console script.

Type: **adapted**. Starting model: examples/#272 Groovy/hello.groovy; adapted/original content for this suffix.

Original variant adapted to the role of the suffix; the existing main files are not modified. No verification is inherited from the model.

## Verification command or procedure

From the variant directory, except for explicit references to the model. `<output>`
indicates an external temporary directory; dependencies and compiled products are not
part of the deliverable.

```text
groovy render.groovy
```

Expected result: Hello, World!

## Earlier status
Artifact: **created**.
syntax: **not verified**. behavior: **not verified**.
No positive flag is inherited from the main sample or another suffix.
Checking only the bytes or metadata does not establish parsing or execution.

Remaining requirements:
- The variant has not yet been checked with the native toolchain indicated.

## Primary sources

- [https://groovy-lang.org/syntax.html#_string_interpolation](https://groovy-lang.org/syntax.html#_string_interpolation)
- [https://groovy-lang.org/](https://groovy-lang.org/)
- [https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml](https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml)
- [https://docs.groovy-lang.org/latest/html/documentation/template-engines.html](https://docs.groovy-lang.org/latest/html/documentation/template-engines.html)
