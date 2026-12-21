# #234 Game Maker Language

## Verified on December 21, 2026 with GameMaker LTS 2026

GameMaker compiled the unchanged `hello.gml` as the Create event of an object and ran it on Windows. The Output window shows `Hello, World!`. A broken copy was rejected by the compiler. [Evidence](verification/native_20261221_gamemaker_lts2026.json).

![GameMaker Output window](verification/native_20261221_gamemaker_output.jpg)

No account was needed. To repeat it, install [GameMaker](https://gamemaker.io/en/download), create an object, paste `hello.gml` into its Create event, place the object in the room and choose Run (F5).

## Earlier run on November 19, 2026 (OpenGMK grammar, unofficial, superseded)

The compatible parser read the declaration and assignment as separate statements. The evaluator resolved the actual parsed variable and concatenation and captured the exact greeting from the parsed show_debug_message call.

Run `cargo run --quiet (compiled OpenGMK grammar and recorded evaluator)`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave800_main.json).

[Prior attempt](verification/native_20261119_wave800_prior_attempt.json).

<details>
<summary>Earlier instructions and evidence</summary>

Voice and canonical order of the `reference/languages.yml` of the corpus.Sources and fixtures are original.

## Goal

Run GML code in a Create event and show Hello, World! in GameMaker log.

L’artefatto è codice Game Maker Language per il contesto di un evento, con variabile locale e show_debug_message. Il file non viene dichiarato come un progetto GameMaker completo.

## Toolchain and reproduction

GameMaker IDE/runtime, versione effettiva da registrare

Commands in the example folder with the tools available in PATH. Use a temporary copy for build and output; test dependencies are isolated in work.

```text
Inserire hello.gml nell’evento Create di un oggetto in una room, poi eseguire il progetto.
```

## Expected result and status

The debug log shows Hello, World! once.

Artifact created: yes. Syntax and behavior verified on 2026-12-21 (see the top of this page).

## Primary sources

- https://manual.gamemaker.io/monthly/en/GameMaker_Language/GML_Reference/Debugging/show_debug_message.htm

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.gml` | [hello.gml](hello.gml) syntax and behavior verified |

</details>
