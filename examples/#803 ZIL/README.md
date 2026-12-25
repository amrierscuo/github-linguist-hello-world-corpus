# #803 ZIL

Compile the original ZIL source and assemble/run the Z-machine greeting.

## Toolchain

ZILF 1.9; ZAPF 1.9; Frotz2.54

## Procedure

zilf build hello.zil build/hello.zap -S; zapf build/hello.zap; dfrotz -m build/hello.z3

## Expected result

Hello, World!

## Status

syntax and behavior verified.

The ZAP entry contains textual assembly generated from our original ZIL source, plus the compiler's include files.

Real check 2026-10-08T13:38:32.256505+00:00: [log](verification/result.json).
The log includes SHA-256 of sources/checker, versions, commands, exit codes, stdout/stderr and the scope of the check.

## Screenshot

![Screenshot of the ZIL sample](verification/screenshot_20261224.png)

Complete window of the story player Frotz 2.55. It plays the story that ZILF and ZAPF 1.9 made from the sample. The recorded test made the story on Windows and played it in the text-only version of Frotz 2.54.

Frotz, by Stefan Jokisch, Aldo Cumani, David Griffith and contributors, GNU GPL 2.0 or later. The image is under the same license. The image is excluded from the project's MIT License. [GNU GPL 2.0](../../site/screenshots/licenses/GPL-2.0.txt), [Source of Frotz 2.55](https://gitlab.com/DavidGriffith/frotz/-/tree/2.55), [ZILF](https://github.com/taradinoc/zilf).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/803.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51679171254/job/159750133459), [record with versions and SHA-256](verification/screenshot_20261224.json).

## Primary sources

- [https://github.com/taradinoc/zilf](https://github.com/taradinoc/zilf)
- [https://github.com/taradinoc/zilf/releases/tag/1.9](https://github.com/taradinoc/zilf/releases/tag/1.9)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.zil` | [hello.zil](hello.zil) verified |
| `.mud` | [hello.mud](variants/mud-6f2646fc/hello.mud) created; verification pending |
