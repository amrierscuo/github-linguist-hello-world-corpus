# 0695: SystemVerilog: `.svh`

SystemVerilog header with macro and guard.

Origin: original example written for the role of this suffix.

Main artifact: `hello.svh`.

Planned check, from the variant folder:

```text
iverilog -g2012 -I . -o work/hello.vvp main.sv; vvp work/hello.vvp
```

Expected result: Hello, World!

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://steveicarus.github.io/iverilog/usage/command_line_flags.html](https://steveicarus.github.io/iverilog/usage/command_line_flags.html)
