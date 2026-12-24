# #189 Eiffel

## Verified on November 18, 2026

Gobo Eiffel compiled and linked the original class. The resulting executable printed the exact greeting.

Run `gec --finalize --cc=gcc hello_world.e; run native executable`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Compile an Eiffel root class and print Hello, World! followed by a newline.

Canonical type `programming`, language_id `99`.

Toolchain provided: EiffelStudio with ec compiler and basic library.

From the example directory:

```sh
Compile hello_world.e as root class HELLO_WORLD, creation make; run the resulting program.
```

Expected result: stdout `Hello, World!` followed by a newline.

The system configuration is created in the IDE or with the single-file compilation function documented for the distribution.

Initial state: created; syntax and behavioral verification pending. Native toolchain not yet run: syntax and behavior verifications remain pending.

Sources for the language/format and original implementations:

- [Eiffel — Hello World and compilation](https://www.eiffel.org/article/hello_world)
- [Eiffel — language tutorial](https://www.eiffel.org/doc/eiffel/ET-_Hello_World)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.e` | [hello_world.e](hello_world.e) Syntax and behavior verified |

</details>
