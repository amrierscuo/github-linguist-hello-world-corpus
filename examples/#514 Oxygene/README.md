# #514 Oxygene

## Verified on December 12, 2026

Elements treats .oxygene as an Oxygene project file, as does the Linguist sample, so Hello.oxygene is now the MSBuild project and the unchanged Oxygene source moved to Hello.pas. RemObjects Elements 14.0 built the project for .NET 10 with no errors. Hello.exe and dotnet Hello.dll each printed exactly Hello, World! followed by CRLF and exited with code 0. A copy with missing semicolons was rejected with semicolon (;) expected.

Run from this directory: `ebuild Hello.oxygene && Bin\Release\Hello.exe`.

[Commands, toolchain, output and SHA-256](verification/native_20261212_elements_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Compile an Oxygene entry point for .NET that writes to the console.

Canonical type `programming`, language_id `269`.

Suggested toolchain: RemObjects Elements Oxygene compiler for .NET.

From the example directory:

```sh
ebuild Hello.elements
```

Expected result: .NET program prints Hello, World!.

To complete the build you also need an Elements project that is consistent with the compiler available.

Initial state: created; syntax and semantics pending. RemObjects Elements compiler and build project not set up.

Sources:

- [Oxygene language](https://docs.elementscompiler.com/Oxygene/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.oxygene` | [Hello.oxygene](Hello.oxygene) (project) with [Hello.pas](Hello.pas) (source) Syntax and behavior verified

</details>
