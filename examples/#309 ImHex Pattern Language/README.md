# #309 ImHex Pattern Language

## Verified on November 18, 2026

The official ImHex engine evaluated the unchanged original pattern against its original input. Decoding its URL-escaped output field yields the exact greeting.

Run `plcli format -p hello.hexpat -i hello.txt -o result.json -f json; URL-decode the greeting JSON field`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

## Screenshot

![Screenshot of the ImHex Pattern Language sample](verification/screenshot_20261224.png)

Complete window of ImHex 1.38.1 with the pattern of the sample and the file hello.txt. The pattern marks the 13 bytes of the greeting. The recorded test used the pattern library of the same version, without a window.

ImHex, by WerWolv and contributors, GNU GPL 2.0 only. The image is under the same license. Icons: VS Codicons by Microsoft (CC BY 4.0), Blender icons (CC BY-SA 4.0) and Tabler Icons, © 2020-2025 Paweł Kuna (MIT License). The image is excluded from the project's MIT License. [Tabler Icons notice](../../site/screenshots/Tabler-MIT-2025.txt), [GNU GPL 2.0](../../site/screenshots/licenses/GPL-2.0.txt), [Source of ImHex 1.38.1](https://github.com/WerWolv/ImHex/tree/v1.38.1), [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/309.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51675652913/job/159738507382), [record with versions and SHA-256](verification/screenshot_20261224.json).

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
