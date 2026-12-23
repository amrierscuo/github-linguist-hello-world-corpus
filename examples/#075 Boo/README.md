# #075 Boo

## Verified on December 12, 2026

The Boo 2.0.9.5 interpreter booi compiled and ran the original hello.boo on .NET Framework 4.8.1. It printed the exact line Hello, World! and exited with code 0. A copy with an incomplete expression was rejected with BCE0043.

Run `booi.exe hello.boo`.

[Commands, toolchain, output and SHA-256](verification/native_20261212_net_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry from the corpus's `reference/languages.yml`. The reference and its order remain unchanged. The source was written for this example.

## Goal

Run a concatenation and print in Boo.

The source uses the original Boo syntax and the inference of the string type. It is not converted into Python; the verification requires authentic booi.

## Toolchain and reproduction

Boo with booi and a compatible .NET/Mono runtime; actual version to be recorded

Command from the example folder, with the toolchain indicated available in the PATH. Run the build in a temporary copy to keep the generated files out of the corpus.

```text
booi hello.boo
```

## Expected result and status

stdout Hello, World! followed by newline; exit 0.

Artifact created: yes. syntax verified: no. behavior verified: no.

The source is documented; no native parser or runtime has been performed for this item.

Commitments: Boo/booi and its compatible runtime not available; no Boo compiler has been executed.

## Primary sources

- https://github.com/boo-lang/boo
- https://boo-language.github.io/

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.boo` | [hello.boo](hello.boo) Syntax and behavior verified

</details>
