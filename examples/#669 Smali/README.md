# #669 Smali

## Verification status

Syntax: **verified** with smali 2.5.2 ([evidence](verification/native_20261118_main.json)). Behavior: **pending**: the Android Runtime (ART), the official runtime, has not run this sample. Since 2026-12-17 the corpus counts only a language's official or reference toolchain as verification. The behavior check recorded below used dex2jar 2.4 on a JVM, which is not the official runtime, so it is kept as reference evidence and is not counted (reopened on 2026-12-18).

## Run on November 18, 2026 (syntax counted; behavior check unofficial, not counted)

Smali compiled the unchanged input into DEX. dex2jar translated that DEX into executable JVM bytecode, and executing its main produced the greeting.

Run `smali assemble Hello.smali -o hello.dex; d2j-dex2jar hello.dex -o hello.jar; java -cp hello.jar Hello`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Assemble Smali in DEX with a main method that prints greeting.

Canonical type `programming`, language_id `351`.

Suggested toolchain: Google smali assembler and Android ART/Dalvik for execution.

From the example directory:

```sh
smali assemble Hello.smali -o build/hello.dex
```

Expected result: DEX valid; main Hello, World! print on the Android runtime.

Assembling the DEX does not prove the ART execution; this remains distinct.

Initial state: created; syntax and behavioral verification pending. Toolchain not yet performed: syntax and behavior remain pending.

Sources:

- [Smali](https://github.com/google/smali)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.smali` | [Hello.smali](Hello.smali) syntax verified; behavior pending (unofficial reference run only) |

</details>
