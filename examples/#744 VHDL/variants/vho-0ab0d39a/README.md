# 0744: VHDL: `.vho`

## Latest recorded verification

**Syntax and behavior verified** for `.vho`. Exact file analyzed, elaborated and simulated by GHDL. The .vho testbench also asserts the greeting signal value. [Recorded evidence](../../verification/native_20261104_followup_2e76686f.json).

Hand-written structural VHDL netlist with original wire/constant cells; not declared as a Quartus export.

Provenience: original example written for the role of this suffix.

Main artifact: `hello.vho`.

Control provided, from the folder of the variant:

```text
ghdl: analyze hello.vho and testbench.vhdl in work, elaborate/test greeting_tb
```

Expected result: reports notes Hello, World! after assertion on the signal.

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://ghdl.github.io/ghdl/using/InvokingGHDL.html](https://ghdl.github.io/ghdl/using/InvokingGHDL.html)
