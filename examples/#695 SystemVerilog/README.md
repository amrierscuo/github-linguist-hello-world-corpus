# #695 SystemVerilog

Canonical entry `SystemVerilog`, type `programming`, language_id `363`.

Compile and simulate a SystemVerilog2012 testbench that prints the greeting.

## Toolchain and reproduction

Authentic Icarus SystemVerilog compiler and vvp simulator, Icarus 12.0-2build2. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Icarus Verilog12.0 authentic, frontend selected with -g2012; relocated tool uses -B for native components.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
iverilog -g2012 -o build/hello.vvp hello.sv; vvp build/hello.vvp
```

Expected result: Hello, World! in the conforming result, according to the described scope.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

Genuine compiler and simulator run string, display and finish; exact first stdout line.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://steveicarus.github.io/iverilog/usage/command_line_flags.html](https://steveicarus.github.io/iverilog/usage/command_line_flags.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.sv` | [hello.sv](hello.sv), [main.sv](variants/svh-80e139de/main.sv), [main.sv](variants/vh-02180d63/main.sv) created; verification pending |
| `.svh` | [hello.svh](variants/svh-80e139de/hello.svh) created; verification pending |
| `.vh` | [hello.vh](variants/vh-02180d63/hello.vh) created; verification pending |
