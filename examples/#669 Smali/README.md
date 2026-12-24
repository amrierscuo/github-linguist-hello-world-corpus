# #669 Smali

## Verified on December 18, 2026 with smali 2.5.2 and the Android Runtime of Android 14

smali 2.5.2 assembled the unchanged `Hello.smali` into `hello.dex` on a GitHub-hosted Ubuntu 24.04 runner. The Android Runtime (ART) of Android 14 (API 34, `google_apis` x86_64 system image, build UE1A.230829.050) in the official Android Emulator 37.3.10.0 then ran it with `dalvikvm -cp /data/local/tmp/hello.dex Hello`, which printed Hello, World! and a newline. [Workflow run](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/50381851932) from [verify-official.yml](../../.github/workflows/verify-official.yml). [Evidence](verification/native_20261218_art.json).

## Earlier run on November 18, 2026 (smali 2.5.2 syntax check; dex2jar behavior check, unofficial; superseded)

Smali compiled the unchanged input into DEX. dex2jar translated that DEX into executable JVM bytecode, and executing its main produced the greeting.

Run `smali assemble Hello.smali -o hello.dex; d2j-dex2jar hello.dex -o hello.jar; java -cp hello.jar Hello`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Assemble Smali into DEX with a main method that prints the greeting.

Canonical type `programming`, language_id `351`.

Suggested toolchain: Google smali assembler and Android ART/Dalvik for execution.

From the example directory:

```sh
smali assemble Hello.smali -o build/hello.dex
```

Expected result: valid DEX; main prints Hello, World! on the Android runtime.

Assembling the DEX does not prove ART execution; that remains a separate matter.

Initial state: created; syntax and behavioral verification pending. Toolchain not yet run: syntax and behavior remain pending.

Sources:

- [Smali](https://github.com/google/smali)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.smali` | [Hello.smali](Hello.smali) Syntax and behavior verified |

</details>
