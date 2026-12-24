# #362 KoLmafia ASH

## Verified on November 18, 2026

The genuine KoLmafia interpreter executed the original ASH entry point. The configured console logger captured its actual greeting.

Run `java -cp <KoLmafia JAR> RunAsh.java`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Voice and canonical order of the `reference/languages.yml` of the corpus.Sources and fixtures are original.

## Goal

Interpret KoLmafia ASH and print Hello, World!.

The main input point chains a string variable with print. The test requires the parser/interpreter ASH of the KoLmafia distribution.

## Toolchain and reproduction

Original KoLmafia/ASH; version to be recorded

Commands in the example folder with the tools available in PATH. Use a temporary copy for build and output; test dependencies are isolated in work.

```text
In the KoLmafia CLI: call hello.ash
```

## Expected result and status

Console contains Hello, World!.

Artifact created: yes. syntax verified: no. behavior verified: no.

Documented source; no native parser/compiler/runtime performed for this item.

Commitments: KoLmafia not prepared; no connection to the game performed.

## Primary sources

- https://github.com/kolmafia/kolmafia
- https://raw.githubusercontent.com/kolmafia/kolmafia/main/src/net/sourceforge/kolmafia/textui/Parser.java

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.ash` | [hello.ash](hello.ash) Syntax and behavior verified |

</details>
