# #201 FIRRTL

## Verified on November 18, 2026

CIRCT translated the FIRRTL circuit. The RTL simulator returned the exact port bytes independently of the programmed printf output.

Run `firtool hello.fir -o hello.sv; iverilog -g2012 -s tb -o sim tb.sv hello.sv; vvp sim`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

[Earlier evidence](verification/native.json).

[Prior attempt](verification/native_20261118_prior_attempt.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `FIRRTL`, type `programming`, language_id `906694254`.

Describe a FIRRTL circuit with thirteen ASCII outputs that form the greeting and a printf active when reset is low.

## Toolchain and reproduction

Required authentic toolchain not available/configured, unavailable / not verified. Test environment: **Windows x64**.

Requires CIRCT firtool and an RTL simulator. Provide clock and reset to the module; samples greeting[0..12] must rebuild the greeting.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
firtool hello.fir -o build/hello.sv; simulate the Hello module with clock and reset in an RTL testbench
```

Expected result: Compiler accepts the circuit; ASCII outputs and printf produce Hello, World! during simulation.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

The text is an original circuit, with a vector UInt<8>[13] and the printf of the FIRRTL language. No compiler/simulator is available; the mere bytes present in the source are not a proof of execution.

Remaining requirements:

- CIRCT firtool and RTL simulation are unavailable.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final location of the
sources verified in staging. Tool availability checks alone do not establish parsing
or execution. Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://github.com/chipsalliance/firrtl-spec](https://github.com/chipsalliance/firrtl-spec)
- [https://circt.llvm.org/docs/Dialects/FIRRTL/](https://circt.llvm.org/docs/Dialects/FIRRTL/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.fir` | [hello.fir](hello.fir) Syntax and behavior verified |

</details>
