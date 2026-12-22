# #370 LSL

## Verification status

Syntax and behavior: **verified** on 2026-12-22 with [SLua](https://github.com/secondlife/slua) 0.751.0, the script compiler and runtime that Linden Lab publishes for Second Life. It includes Linden Lab's LSL compiler. The unchanged sample compiles, its `state_entry` event runs and the output is exactly `Hello, World!`. A copy with a misspelled variable is rejected.

![Source, run and exit code in a console](verification/native_20261222_slua_0_751_0.png)

To repeat the check, download the [0.751.0 release](https://github.com/secondlife/slua/releases/tag/v0.751.0) for your system and run:

```text
slua --lsl hello.lsl
```

No Second Life account is needed. This run did not take place inside Second Life: in the command-line program, `llOwnerSay` writes to standard output instead of the owner's chat.

[Version, commands, output, control and SHA-256](verification/native_20261222_slua_0_751_0.json).

## Reference run on November 18, 2026 (unofficial, not counted)

The Lummao LSL compiler and runtime processed the original state_entry event. A local llOwnerSay capture received precisely one greeting.

Run `Compile hello.lsl with Lummao, execute its state machine and capture llOwnerSay locally`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Voice and canonical order of the `reference/languages.yml` of the corpus.Sources and fixtures are original.

## Goal

Al ricevimento di state_entry, comunicare Hello, World! al proprietario tramite LSL.

The default state contains a state_entry event and calls llOwnerSay; the greeting is executable code for the LSL runtime.

## Toolchain and reproduction

Second Life/LSL o runtime compatibile; versione da registrare

Commands in the example folder with the tools available in PATH. Use a temporary copy for build and output; test dependencies are isolated in work.

```text
Caricare hello.lsl come script di un oggetto e avviare state_entry.
```

## Expected result and status

Owner's chat contains Hello, World!.

Artifact created: yes. syntax verified: no. behavior verified: no.

Documented source; no native parser/compilatore/runtime performed for this item.

Commitments: Runtime LSL unavailable; no access to the online platform.

## Primary sources

- https://wiki.secondlife.com/wiki/LSL_Portal
- https://wiki.secondlife.com/wiki/LlOwnerSay

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.lsl` | [hello.lsl](hello.lsl) verified with Linden Lab SLua 0.751.0 |
| `.lslp` | [hello.lslp](variants/lslp-5b201320/hello.lslp) created; verification pending |

</details>
