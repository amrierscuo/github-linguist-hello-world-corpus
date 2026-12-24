# #436 Mint

## Verified on November 18, 2026

Mint compiled the original component, and evaluating the emitted browser code in a headless DOM rendered the expected paragraph.

Run `mint build; node render.cjs with jsdom`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

[Prior attempt](verification/native_20261118_wave736_prior_attempt.json).

<details>
<summary>Earlier instructions and evidence</summary>

Compile a Mint Main component and show the greeting in a paragraph.

Canonical type `programming`, language_id `968740319`.

Suggested toolchain: Mint compiler compatible with the typed Html syntax.

From the example directory:

```sh
mint build
```

Expected result: compilation succeeded; the application shows Hello, World!.

The Html syntax is documented in the guide; the compatibility with the available compiler version must be verified.

Initial state: created; syntax and behavioral verification pending. Toolchain not yet run: syntax and behavior remain pending.

Sources:

- [Mint — Main component](https://api.mint-lang.com/guide/getting-started/the-main-component)
- [Mint — implementation](https://github.com/mint-lang/mint)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.mint` | [Main.mint](source/Main.mint) Syntax and behavior verified |

</details>
