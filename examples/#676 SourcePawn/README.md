# #676 SourcePawn

## Verification status

Syntax: **verified** with AlliedModders spcomp 1.12.0.7260 ([evidence](verification/native_20261118_wave736_main.json)). Behavior: **pending**: a SourceMod game server, the official runtime, has not run this sample. Since 2026-12-17 the corpus counts only a language's official or reference toolchain as verification. The behavior check recorded below used the pysmx compatible VM, which is not the official runtime, so it is kept as reference evidence and is not counted (reopened on 2026-12-18).

## Run on November 18, 2026 (syntax counted; behavior check unofficial, not counted)

The released compiler compiled the original plugin. The published compatible VM executed the actual SMX OnPluginStart entry point and emitted the exact greeting.

Run `spcomp64 -i <SourceMod include> hello.sp -ohello.smx; python runtime-check.py`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Fill out a SourcePawn plugin that prints greeting to its upload.

Canonical type `programming`, language_id `354`.

Provided Toolchain: SourceMod spcomp and a Source engine test server.

From the example directory:

```sh
spcomp hello.sp -o build/hello.smx
```

Expected result: compiled plugin and server console contains Hello, World!.

The compiler tries the plugin; the callback requires the game server for the behavior.

Initial state: created; syntax and behavioral verification pending. Toolchain not yet performed: syntax and behavior remain pending.

Sources:

- [SourcePawn](https://wiki.alliedmods.net/Introduction_to_SourcePawn_1.7)
- [SourceMod](https://www.sourcemod.net/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.sp` | [hello.sp](hello.sp), [main.sp](variants/inc-dd126fb7/main.sp) created; verification pending |
| `.inc` | [hello.inc](variants/inc-dd126fb7/hello.inc) created; verification pending |

</details>
