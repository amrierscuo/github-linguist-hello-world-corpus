# #309 ImHex Pattern Language

## Verified on November 18, 2026

The official ImHex engine evaluated the unchanged original pattern against its original input. Decoding its URL-escaped output field yields the exact greeting.

Run `plcli format -p hello.hexpat -i hello.txt -o result.json -f json; URL-decode the greeting JSON field`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Map 13 ASCII bytes of Hello, World! with an ImHex pattern.

## Toolchain

Official ImHex / PatternLanguage; version to be recorded

## Commands and procedure

In ImHex open hello.txt as data, load hello.hexpat and Evaluate; inspect greeting

## Expected result

Pattern greeting[ 13 ] at 0 contains exactly Hello, World!.

## Status

Syntax and behavior verification pending.

hello.txt is an ASCII fixture without newline, 13 bytes long. The original pattern describes a view of the data and does not print. Only the official evaluator can validate syntax and mapping.

Remaining requirements:
- ImHex/PatternLanguage evaluator unavailable; no custom parser is counted as verification.

## Primary sources

- [https://github.com/WerWolv/PatternLanguage](https://github.com/WerWolv/PatternLanguage)
- [https://imhex.werwolv.net/](https://imhex.werwolv.net/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.hexpat` | [hello.hexpat](hello.hexpat) Syntax and behavior verified |

</details>
