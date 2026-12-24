# 0749: Verilog: `.veo`

Verilog instance template to be included in the caller.

Origin: original example written for the role of this suffix.

Main artifact: `hello.veo`.

Planned check, from the variant folder:

```text
iverilog -I . -s main -o work/hello.vvp main.v hello.v; vvp work/hello.vvp
```

Expected result: Hello, World!

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://docs.amd.com/r/en-US/ug901-vivado-synthesis/Instantiating-Verilog-Modules](https://docs.amd.com/r/en-US/ug901-vivado-synthesis/Instantiating-Verilog-Modules)
