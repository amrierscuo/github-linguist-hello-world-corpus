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

## Primary sources

- [https://github.com/taradinoc/zilf](https://github.com/taradinoc/zilf)
- [https://github.com/taradinoc/zilf/releases/tag/1.9](https://github.com/taradinoc/zilf/releases/tag/1.9)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.zil` | [hello.zil](hello.zil) verified |
| `.mud` | [hello.mud](variants/mud-6f2646fc/hello.mud) created; verification pending |
