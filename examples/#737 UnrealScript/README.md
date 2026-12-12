# #737 UnrealScript

## Verified on December 12, 2026

UDK February 2015 compiled the original Hello.uc in a CorpusHello package with 0 errors and 0 warnings. A dedicated server loaded ExampleMap with a test GameInfo that spawned the Hello actor; its PostBeginPlay wrote the exact line ScriptLog: Hello, World! and the engine exited with code 0. A copy without the semicolon after Super.PostBeginPlay() was rejected with a compile error.

Run `UDK.com make -unattended -nopause && UDK.com server "ExampleMap?game=CorpusHello.CorpusHelloGame" -unattended -nopause`.

[Commands, toolchain, output and SHA-256](verification/native_20261212_net_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Fill out an Actor UnrealScript and register your greeting at the start.

## Toolchain

Unreal Engine3/UDK UnrealScript compiler

## Procedure

Insert Hello.uc into the UDK test package; UDK make; place the Actor on the map.

## Expected result

Hello, World!

## Status

Syntax and behavioral verification pending.



Remaining requirements:
- UDK/compiler UnrealScript and runtime map not available.

## Primary sources

- [https://docs.unrealengine.com/udk/Three/UnrealScriptReference.html](https://docs.unrealengine.com/udk/Three/UnrealScriptReference.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.uc` | [Hello.uc](Hello.uc) Syntax and behavior verified

</details>
