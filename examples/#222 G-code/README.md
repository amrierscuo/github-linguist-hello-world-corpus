# #222 G-code

## Verified on November 18, 2026

Klipper’s actual G-code dispatcher invoked the M117 display command from the original file. Its display-status module stored the exact message in a fixture without a printer or motion.

Run `PYTHONPATH=<Klipper checkout> python3 check.py`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

[Earlier evidence](verification/toolchain.json).

<details>
<summary>Earlier instructions and evidence</summary>

Entry and canonical order of the corpus's `reference/languages.yml`. Sources and fixtures are original.

## Goal

Define the Hello, World! LCD message with M117 in the Marlin dialect, without movements.

The original gcodeparser parser recognizes M117 but treats the message letters as parameters: this lexical test does not validate the complete dialect. No command has been sent to machines or serial ports.

## Toolchain and reproduction

Marlin M117; Python parser gcodeparser 0.3.0 tested offline

Commands in the example folder with the tools available in PATH. Use a temporary copy for build and output; test dependencies are isolated in work.

```text
Offline only: analyze hello.gcode with a parser that supports Marlin M117 free text.
```

## Expected result and status

The M117 command has the Hello, World! message; it does not contain movement instructions.

Artifact created: yes. syntax verified: no. behavior verified: no.

The `verification/toolchain.json` log records provenance and versions, SHA-256 of sources, actual commands, exit/stdout/stderr and test scope.

Blockers: The available parser does not properly support the free-text argument of M117; syntax of the dialect and LCD message remain unchecked.

## Primary sources

- https://marlinfw.org/docs/gcode/M117.html
- https://github.com/AndyEveritt/GcodeParser

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.g` | [hello.g](variants/ext-g-2e67/hello.g) created; verification pending |
| `.cnc` | [hello.cnc](variants/ext-cnc-2e636e63/hello.cnc) created; verification pending |
| `.gco` | [hello.gco](variants/ext-gco-2e67636f/hello.gco) created; verification pending |
| `.gcode` | [hello.gcode](hello.gcode) Syntax and behavior verified |

</details>
