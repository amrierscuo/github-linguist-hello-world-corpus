# #822 mcfunction

## Verified on December 18, 2026 with the Minecraft 26.4.1 server

A Minecraft: Java Edition 26.4.1 dedicated server loaded the unchanged `hello.mcfunction` in a data pack. `function corpus:hello` ran, and `data get storage corpus:hello greeting` returned "Hello, World!". [Evidence](verification/native_20261218_minecraft_server.json).

## Earlier run on November 19, 2026 (MCFunction Interpreter 0.1.0, unofficial, superseded)

The compatible interpreter loaded the exact function as a datapack entry, executed data modify storage, and read the greeting back under the declared corpus:hello storage key.

Run `mcfun (REPL: load pack, run corpus:hello, storage, stats)`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave756_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Write the greeting to the storage of a Minecraft Java datapack.

## Toolchain

Minecraft Java command parser/runtime

## Procedure

Insert hello.mcfunction into a compatible datapack; run /function corpus:hello and /data get storage corpus:hello greeting.

## Expected result

Hello, World!

## Status

Syntax and behavior verification pending.

The goal is a local string in the storage of the test world, without chat messages or external connections.

Remaining requirements:
- Minecraft Java runtime/datapack test unavailable.

## Primary sources

- [https://minecraft.wiki/w/Commands/data](https://minecraft.wiki/w/Commands/data)
- [https://www.minecraft.net/en-us/article/minecraft-java-edition-1-21](https://www.minecraft.net/en-us/article/minecraft-java-edition-1-21)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.mcfunction` | [hello.mcfunction](hello.mcfunction) Syntax and behavior verified |

</details>
