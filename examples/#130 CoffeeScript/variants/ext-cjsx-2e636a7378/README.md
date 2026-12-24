# 0130 CoffeeScript: variant `.cjsx`

Role: JSX component in CoffeeScript, requires a CJSX frontend before CoffeeScript.

Type: **adapted**. Starting model: examples/#130 CoffeeScript/hello.coffee; adapted/original content for this suffix.

Original variant adapted to the role of the suffix; the existing main files are not modified. No verification is inherited from the model.

## Verification command or procedure

From the variant directory, except for explicit references to the model. `<output>`
indicates an external temporary directory; dependencies and compiled products are not
part of the deliverable.

```text
coffee-react-transform hello.cjsx > <output>/hello.coffee; coffee -c -o <output> <output>/hello.coffee; node <output>/hello.js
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

- [https://coffeescript.org/#installation](https://coffeescript.org/#installation)
- [https://coffeescript.org/#strings](https://coffeescript.org/#strings)
- [https://github.com/jashkenas/coffeescript](https://github.com/jashkenas/coffeescript)
- [https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml](https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml)
- [https://github.com/jsdf/coffee-react-transform](https://github.com/jsdf/coffee-react-transform)
