# #106 Cairo Zero

## Verified on November 18, 2026

The official Cairo 0 compiler generated and executed the exact VM program. The output field element decoded to all thirteen greeting bytes.

Run `cairo-compile hello.cairo --output program.json; cairo-run --program=program.json --layout=small --print_output`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Write to the Cairo Zero output a felt that encodes Hello, World! in big-endian ASCII.

Canonical type: `programming`; `language_id`: `891399890`.

Suggested toolchain: cairo-lang 0.14.x (Cairo Zero) in a compatible Python environment.

From the example folder, depending on the PATH:

```sh
mkdir -p build
cairo-compile hello.cairo --output=build/hello.json
cairo-run --program=build/hello.json --layout=plain --print_output
```

Expected result: numeric output `5735816763073854918203775149089`, which decoded as big-endian bytes gives `Hello, World!`.

The Zero runtime exposes field cells, not a text console. The short 13 byte string fits into one felt. This test is about output and decoding, without cryptographic proof generation.

Initial state: artifact created, syntax and behavioral verification pending. Specific toolchain not yet run on this example; syntax and behavior remain to be checked.

Primary sources or original references of the project:

- [Cairo Zero — original serialize_word](https://github.com/starkware-libs/cairo-lang/blob/master/src/starkware/cairo/common/serialize.cairo)
- [Cairo Zero — segments and output](https://docs.cairo-lang.org/cairozero/how_cairo_works/segments.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.cairo` | [hello.cairo](hello.cairo) Syntax and behavior verified |

</details>
