# #707 Talon

## Verified on December 18, 2026 with Talon 1.0.0

Talon 1.0.0 loaded the unchanged `hello.talon` from its user folder on Windows 11, with its Conformer D2 speech engine. It came from the official Windows installer on talonvoice.com, which installed version 0.4.0; that version updated itself to 1.0.0 at its first start. In Talon's REPL, `sim("hello world")` reported that the phrase matches the `hello world` rule in `user\hello.talon`. `mimic("hello world")`, which hands the words to Talon as if they had been spoken, then made Talon type Hello, World! into a focused text box ([screenshot of the text](verification/native_20261218_talon_text.png)). No microphone was used. [Evidence](verification/native_20261218_talon.json).

## Earlier run on November 19, 2026 (community tree-sitter grammar, unofficial, superseded)

The compatible grammar resolved the exact spoken phrase binding to the insert action and decoded its string argument. The test exercises the file’s command mapping headlessly.

Run `python evaluate.py`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave800_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry and order from reference/languages.yml. The source and fixtures are original.

## Goal

Enter Hello, World! when Talon recognizes the hello world command.

The file declares a global context and the insert action. The execution requires Talon and a controlled input session.

## Toolchain and reproduction

Talon, version to be recorded

Commands from the example folder; use tools installed in PATH and a temporary copy for build/output. The test dependencies are isolated in work.

```text
Talon: load hello.talon in the test profile and say hello world
```

## Expected result and status

Inserted text: Hello, World!.

Artifact created: yes. syntax verified: no. behavior verified: no.

Documented source; no original parser/compiler/runtime was run for this item.

Blockers: Talon unavailable; recognition and insertion pending.

## Primary sources

- https://talonvoice.com/docs/

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.talon` | [hello.talon](hello.talon) Syntax and behavior verified |

</details>
