# 0696: `.8xp`

TI program - 84 Plus tokenized and container/checksum products really from the original library tivars; source Disp original and generator included. No calculator/emulator execution declared.

Origin: original producer/serializer executed, as recorded in the log.

Main artifact: `hello.8xp`.

Planned check:

```text
python --version
python generate.py
```

Expected result: tivars reads back Disp "Hello, World!" identically; execution on TI-84 Plus still pending

State: created; syntax verified; behavior not verified.

Observed toolchain: tivars 1.1.1; Python 3.13.9.

Actual scope: Native serialization/tokenization and roundtrip with tivars. The parser recognizes the program and preserves the Disp tokens; a TI runtime was not run.

Log: `verification/result.json`; SHA-256 of each source/support file of the variant, commands, exit code and actual output. Build/cache remain under `work/verify_extensions_561_836`.

Blockers: execution of the program on a TI-84 Plus calculator/emulator is still pending.

Primary sources:

- [https://github.com/TI-Toolkit/tivars_lib_py](https://github.com/TI-Toolkit/tivars_lib_py)
