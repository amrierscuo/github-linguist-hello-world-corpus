# 0170 Dotenv: variant `.env`

Role: dotenv file; .env suffix with the same key/value pairs as the model .env.example.

Variant type: **alias**. Byte-identical copy of examples/#170 Dotenv/.env.example

Byte-identical copy of the stated model: byte equality is not equivalent to a new toolchain test on the new suffix.

## Verification command or procedure

From the variant directory, except for explicit references to the model. `<output>`
indicates an external temporary directory; dependencies and compiled products are not
part of the deliverable.

```text
original dotenv: dotenv.parse(readFileSync("hello.env")); verify the greeting property of the model.
```

Expected result: Object exactly {GREETING:"Hello, World!"}; greeting printed and exit 0.

## Status

Artifact: **created**.
syntax: **not verified**. behavior: **not verified**.
No positive flag is inherited from the main sample or another suffix.
Checking only the bytes or metadata does not establish parsing or execution.

Remaining requirements:
- The variant has not yet been checked with the native toolchain indicated.

## Primary sources

- [https://github.com/motdotla/dotenv#usage](https://github.com/motdotla/dotenv#usage)
- [https://github.com/motdotla/dotenv#parse](https://github.com/motdotla/dotenv#parse)
- [https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml](https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml)
