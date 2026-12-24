# #110 Carbon

## Verified on November 18, 2026

The official nightly Carbon toolchain compiled and linked the original program. The executable produced the greeting.

Run `carbon compile hello.carbon -o hello.o; carbon link hello.o -o hello; ./hello`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Define the Run entry function of the current Carbon toolchain to print Hello, World!.

Canonical type: `programming`; `language_id`: `55627273`.

Suggested toolchain: Carbon experimental, syntax of the commit df3cf9294397bed0db1ae31aa7c3584dce6a075.

From the example folder, depending on the PATH:

```sh
carbon compile --phase=check hello.carbon
```

Expected result: type check accepted; with the execution pipeline of the same toolchain, prints `Hello, World!\n`.

The Carbon syntax is experimental and is pinned to the specified commit. The documented command checks the types: it is not to be mistaken for an execution test; linking and execution remain to be tried.

Initial state: artifact created, syntax and behavioral verification pending. Specific toolchain not yet run on this example; syntax and behavior remain to be checked.

Primary sources or original references of the project:

- [Carbon — original example pinned to a commit](https://github.com/carbon-language/carbon-lang/blob/df3cf9294397bed0db1aae31aa7c3584dce6a075/examples/hello_world.carbon)
- [Carbon — driver](https://github.com/carbon-language/carbon-lang/blob/df3cf9294397bed0db1aae31aa7c3584dce6a075/toolchain/docs/driver.md)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.carbon` | [hello.carbon](hello.carbon) Syntax and behavior verified |

</details>
