# #302 IGOR Pro

## Verified on December 3, 2026

Igor Pro loaded the original hello.ipf as a global procedure and compiled it for execution. The separate test procedure called HelloWorld() and read the resulting Hello, World! line back from the Igor History area. The application exited successfully within an offline virtual display.

Run `With the original hello.ipf and CaptureCorpusHistory.ipf in the Igor Procedures directory, run Igor64.exe /I /Q /UNATTENDED /START=3 /X "CaptureCorpusHistory()"`.

[Commands, toolchain, output and SHA-256](verification/native_20261203_wave800_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Run HelloWorld in Igor Pro and write greeting in History.

## Toolchain

WaveMetrics Igor Pro; versione da registrare

## Commands and procedure

Upload hello.ipf in the Procedures window; Complete; in the Igor command: HelloWorld()

## Expected result

History contains Hello, World!.

## Status

Syntax and behavioral verification pending.

La funzione originale usa Print; rtGlobals=3 sceglie l’accesso moderno rigoroso alle variabili. Nessuna finestra/grafico è necessaria per il risultato.

Remaining requirements:
- Igor Pro proprietario/licenza unavailable; compilazione e History pending.

## Primary sources

- [https://www.wavemetrics.com/products/igorpro/programming](https://www.wavemetrics.com/products/igorpro/programming)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.ipf` | [hello.ipf](hello.ipf) Syntax and behavior verified |

</details>
