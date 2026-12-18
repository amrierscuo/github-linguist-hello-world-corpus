# #370 LSL

## Verification status

Syntax and behavior: **pending**. Second Life, the official toolchain, has not run this sample. Since 2026-12-17 the corpus counts only a language's official or reference toolchain as verification. The Lummao 0.5.2 run recorded below used an independent, unofficial implementation, so it is kept as reference evidence and is not counted (reopened on 2026-12-18).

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
| `.lsl` | [hello.lsl](hello.lsl) created; verification pending (unofficial reference run only) |
| `.lslp` | [hello.lslp](variants/lslp-5b201320/hello.lslp) created; verification pending |

</details>
