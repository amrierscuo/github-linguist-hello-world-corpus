# 0190 Elixir: variant `.ex`

Role: Compilable Elixir .ex source; the top-level body uses the same language as .exs.

Variant type: **alias**. Byte-identical copy of examples/#190 Elixir/hello.exs

Byte-identical copy of the stated model: byte equality is not equivalent to a new toolchain test on the new suffix.

## Verification command or procedure

From the variant directory, except for explicit references to the model. `<output>`
indicates an external temporary directory; dependencies and compiled products are not
part of the deliverable.

```text
elixirc -o <output> hello.ex; verify the stdout of the evaluation of the Elixir unit body.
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

- [https://elixir.hexdocs.pm/introduction.html](https://elixir.hexdocs.pm/introduction.html)
- [https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml](https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml)
