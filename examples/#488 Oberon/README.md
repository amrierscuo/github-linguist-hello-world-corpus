# #488 Oberon

## Verified on December 19, 2026 with ETH Oberon 2.5

The official ETH PlugIn Oberon 2.5 compiled the unchanged `Hello.ob2`. Loading the module wrote `Hello, World!` to the Oberon log. [Evidence](verification/native_20261219_eth_oberon.json), [screenshot](verification/native_20261219_eth_oberon.png) and [public run](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/50476698589). The screenshot shows ETH PlugIn Oberon, whose [notices](../../site/screenshots/ETH-Oberon-notices.txt) apply.

## Earlier run on November 18, 2026 (Vishap Oberon Compiler, unofficial, superseded)

The native Oberon-2 translator compiled the original module and linked it with the genuine standard library. The executable printed the exact greeting.

Run `voc -m -O2 Hello.ob2; ./Hello`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Run an Oberon-2 module that uses Out.

## Toolchain

ETH PlugIn Oberon 2.5 for Windows, with its standard module Out

## Procedure

Run `Compiler.Compile Hello.ob2\s ~`, then load the module with `System.ShowCommands Hello` and read the Oberon log.

## Expected result

Hello, World!

## Status

Syntax and behavior verified.

The file uses the MODULE/IMPORT/BEGIN subset common in Oberon-2; Out is a real dependency of the chosen runtime.

## Primary sources

- [https://www.inf.ethz.ch/personal/wirth/Oberon/Oberon07.Report.pdf](https://www.inf.ethz.ch/personal/wirth/Oberon/Oberon07.Report.pdf)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.ob2` | [Hello.ob2](Hello.ob2) Syntax and behavior verified |

</details>
