# #222 G-code

## Verification status

Syntax and behavior: **verified** on December 24, 2026 with Marlin 2.1.3 in its simulator.

## Official run on December 24, 2026

G-code has many dialects, and M117 with free text belongs to the Marlin firmware. Marlin was built for the simulator that its developers publish. The unchanged file was sent to the simulated serial port, and the simulated display showed the greeting:

```text
$ pio run -e simulator_linux_debug
$ MarlinSimulator --agent-port 8100 --no-audio
$ cat hello.gcode > /dev/tcp/127.0.0.1/8099
```

Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51675652913/job/159738507310) and [commands, output and SHA-256](verification/native_20261224_official.json).

Limits:

- This was a simulator, not a printer. Nothing moved and nothing was heated.
- One line of Marlin's example configuration for the simulator was changed, to open a serial port over the local network.
- The result is a picture of the display, checked by eye. No broken copy was tried.

![Status screen of Marlin with the greeting](verification/native_20261224_official.png)

Complete status screen of Marlin Firmware 2.1.3 in MarlinSimUI 26.11.21, enlarged five times. Marlin Firmware, © MarlinFirmware and contributors, GNU GPL 3.0 or later. The image is under the same license and is excluded from the project's MIT License. MarlinSimUI is under the GNU GPL 2.0 or later. [GNU GPL 3.0](../../site/screenshots/licenses/GPL-3.0.txt), [GNU GPL 2.0](../../site/screenshots/licenses/GPL-2.0.txt), [Source of Marlin 2.1.3](https://github.com/MarlinFirmware/Marlin/tree/2.1.3), [source of MarlinSimUI 26.11.21](https://github.com/MarlinFirmware/MarlinSimUI/tree/v26.11.21).

## Reference run on November 18, 2026 (unofficial, not counted)

Klipper 0.13.0, another printer firmware that understands M117, stored the same message.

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
