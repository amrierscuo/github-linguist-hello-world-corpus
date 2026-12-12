# #736 Uno

## Verified on December 12, 2026

Uno 2.9.3 built the original Hello.uno as the Application of a UnoCore project for the dotnet target with exit code 0. The program ran on a separate invisible Windows desktop and its constructor logged the exact line Hello, World!. The graphical application kept running and was stopped after 15 seconds. A copy with a missing semicolon was rejected with E0000.

Run `uno build dotnet --build-only Hello.unoproj && build\dotnet\debug\Hello.exe`.

[Commands, toolchain, output and SHA-256](verification/native_20261212_net_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Build an application One and record greeting from the manufacturer.

## Toolchain

One compiler/runtime

## Procedure

Create Project One with Hello.uno as Application; a build for the test target and start.

## Expected result

Hello, World!

## Status

Syntax and behavioral verification pending.



Remaining requirements:
- Uno/Fuse compiler e backend non predisposti.

## Primary sources

- [https://fuseopen.com/docs/uno/](https://fuseopen.com/docs/uno/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.uno` | [Hello.uno](Hello.uno) Syntax and behavior verified

</details>
