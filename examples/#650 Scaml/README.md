# #650 Scaml

## Verified on November 18, 2026

Scalate compiled and rendered the unchanged Scaml template. Its rendered HTML contains the exact heading.

Run `scala Check.scala using the Scalate runtime`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Render a Scaml template.

## Toolchain

Scalate Scaml; Scala/JVM

## Procedure

Load hello.scaml with the Scalate template engine and render the template; record API/version.

## Expected result

Hello, World!

## Status

Syntax and behavior verification pending.



Remaining requirements:
- Scalate engine/dependency graph not set up.

## Primary sources

- [https://scalate.github.io/scalate/documentation/scaml-reference.html](https://scalate.github.io/scalate/documentation/scaml-reference.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.scaml` | [hello.scaml](hello.scaml) Syntax and behavior verified |

</details>
