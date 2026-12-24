# #425 Mercury

## Verified on November 18, 2026

A pinned published binary closure provided the native command-line runtime, which evaluated the unchanged original source and emitted the exact greeting.

Run `mmc --make hello; ./hello`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Compile a deterministic Mercury program with io state threading.

Canonical type `programming`, language_id `229`.

Suggested toolchain: Mercury mmc and grade runtime installed.

From the example directory:

```sh
mmc --make hello
./hello
```

Expected result: stdout Hello, World! and LF, exit 0.

main declares det determinism and uses !IO to pass the I/O state.

Initial state: created; syntax and behavioral verification pending. Toolchain not yet run: syntax and behavior remain pending.

Sources:

- [Mercury — hello program](https://www.mercurylang.org/information/doc-latest/mercury_user_guide/Hello-world.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.m` | [hello.m](hello.m) Syntax and behavior verified |
| `.moo` | [hello.moo](variants/moo-3e77aff6/hello.moo) created; verification pending |

</details>
