# 0196 Erlang: variant `.xrl`

Role: Leex lexer specification: returns the greeting token containing the recognized text.

Type: **adapted**. Starting model: examples/#196 Erlang/hello.erl; adapted/original content for this suffix.

Original variant adapted to the role of the suffix; the existing main files are not modified. No verification is inherited from the model.

## Verification command or procedure

From the variant directory, except for explicit references to the model. `<output>`
indicates an external temporary directory; dependencies and compiled products are not
part of the deliverable.

```text
erl -noshell -eval 'leex:file("hello.xrl"), compile:file("hello.erl"), {ok,[{greeting,Text}],_}=hello:string("Hello, World!"), io:format("~s~n",[Text]), halt().'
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

- [https://www.erlang.org/doc/system/seq_prog.html](https://www.erlang.org/doc/system/seq_prog.html)
- [https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml](https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml)
- [https://www.erlang.org/doc/apps/parsetools/leex.html](https://www.erlang.org/doc/apps/parsetools/leex.html)
