# #676 SourcePawn

## Verified on December 18, 2026 with SourceMod 1.12

SourceMod 1.12.0.7265 compiled the unchanged `hello.sp` with spcomp64. Loaded as a plugin on a Half-Life 2: Deathmatch dedicated server (build 11345306) with Metamod:Source 1.12, it printed Hello, World! on the server console, and `sm plugins list` showed `hello.smx`. [Evidence](verification/native_20261218_sourcemod_hl2dm.json).

## Earlier run on November 18, 2026 (spcomp 1.12 with the pysmx compatible VM, superseded)

The released compiler compiled the original plugin. The published compatible VM executed the actual SMX OnPluginStart entry point and emitted the exact greeting.

Run `spcomp64 -i <SourceMod include> hello.sp -ohello.smx; python runtime-check.py`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Compile a SourcePawn plugin that prints the greeting when it is loaded.

Canonical type `programming`, language_id `354`.

Expected toolchain: SourceMod spcomp and a Source engine test server.

From the example directory:

```sh
spcomp hello.sp -o build/hello.smx
```

Expected result: plugin compiled and server console contains Hello, World!.

The compiler tests the plugin; the callback requires the game server for the behavior.

Initial state: created; syntax and behavioral verification pending. Toolchain not yet run: syntax and behavior remain pending.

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
