# #629 SAS

## Verification status

Syntax and behavior: **pending**. SAS, the official toolchain, has not run this sample. Since 2026-12-17 the corpus counts only a language's official or reference toolchain as verification. The StatLang 0.2.0 run recorded below used an independent, unofficial implementation, so it is kept as reference evidence and is not counted (reopened on 2026-12-18).

## Reference run on November 19, 2026 (unofficial, not counted)

Upstream StatLang expanded a SAS macro variable and its %PUT statement emitted the exact greeting. This proof covers the SAS macro subset used by the finalized code.

Run `python run_sas.py hello.sas`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave800_main.json).

[Prior attempt](verification/native_20261119_wave800_prior_attempt.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry and order from reference/languages.yml. The source and fixtures are original.

## Goal

Run a DATA step SAS and write Hello, World! in the log.

DATA _NULL_ avoids creating dataset; the string has declared length13 and PUT writes the calculated value.

## Toolchain and reproduction

SAS Base, versione da registrare

Commands from the example folder; use tools installed in PATH and a temporary copy for build/output. The test dependencies are isolated in work.

```text
sas hello.sas
```

## Expected result and status

Hello, World! in the SAS log.

Artifact created: yes. syntax verified: no. behavior verified: no.

Documented source; no original parser/compiler/runtime performed for this item.

Commitments: SAS runtime/licenza unavailable; hanging execution logs and parser.

## Primary sources

- https://support.sas.com/documentation/cdl/en/basess/58133/HTML/default/a002108635.htm

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.sas` | [hello.sas](hello.sas) created; verification pending (unofficial reference run only) |

</details>
