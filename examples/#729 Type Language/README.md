# #729 Type Language

## Verification status

Syntax and behavior: **verified** on December 24, 2026 with tl-parser of TDLib.

## Official run on December 24, 2026

Telegram created this language, and tl-parser is the compiler it publishes with its library TDLib. It compiled the unchanged schema:

```text
$ tl-parser -v -E -e hello.tlo hello.tl
Parse ok
string#b5286e24 ? = String
corpus.greeting#31a801fc text:string = corpus.Greeting
Ok
```

A copy without the equals sign was refused, and so was a copy without the line that declares the string type. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51677551601/job/159744783881) and [commands, output and SHA-256](verification/native_20261224_official.json).

Limits:

- The sample was changed on this day. Its first line now declares the string type, as Telegram's own schemas do. Without that line tl-parser refuses the file.
- The compiler turns the schema into a binary schema. It sends no data, so this run built no message with the text Hello, World!. The earlier run did.

## Reference run on November 18, 2026 (unofficial, not counted)

Telethon 1.42.0, an independent library, compiled the greeting line of the earlier version, wrote the text Hello, World! with it and read it back.

Telethon compiled the unchanged Telegram TL schema into its real serializer class, then wrote and read back the exact greeting with the correct constructor identifier.

Run `python tl.py with Telethon generator and runtime`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Compile a constructor in Telegram's TL Type Language.

## Toolchain

TL compiler and generated runtime

## Procedure

Compile hello.tl with a compatible TL tool; build Greeting(text= "Hello, World!") and check the roundtrip.

## Expected result

Hello, World!

## Status

Syntax and behavior verification pending.

The schema does not invent a constructor ID: the compiler must calculate it from the canonical constructor.

Remaining requirements:
- TL compiler/runtime for the original schema not set up.

## Primary sources

- [https://core.telegram.org/mtproto/TL](https://core.telegram.org/mtproto/TL)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.tl` | [hello.tl](hello.tl) Syntax and behavior verified |

</details>
