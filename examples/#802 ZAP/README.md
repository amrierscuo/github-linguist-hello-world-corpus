# #802 ZAP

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

Real check 2026-10-08T13:38:32.287467+00:00: [log](verification/result.json).
The log includes SHA-256 of sources/checker, versions, commands, exit codes, stdout/stderr and the scope of the check.

## Primary sources

- [https://github.com/taradinoc/zilf](https://github.com/taradinoc/zilf)
- [https://github.com/taradinoc/zilf/releases/tag/1.9](https://github.com/taradinoc/zilf/releases/tag/1.9)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.zap` | [hello.zap](hello.zap), [hello_data.zap](hello_data.zap), [hello_freq.zap](hello_freq.zap), [hello_str.zap](hello_str.zap) verified |
| `.xzap` | [hello.xzap](variants/xzap-675bdbe5/hello.xzap) verified |
