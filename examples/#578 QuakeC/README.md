# #578 QuakeC

## Verified on November 19, 2026

The native compiler loaded the original progs.src and hello.qc. The upstream VM executed worldspawn from the generated program. The test host bound Quake builtin number 23 to the VM console print implementation and captured the exact broadcast argument.

Run `gmqcc && qcvm progs.dat (build QCVM with the recorded dedicated-host.py adapter)`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave756_main.json).

[Earlier evidence](verification/result.json).

<details>
<summary>Earlier instructions and evidence</summary>

Compile QuakeC and invoke worldspawn in a compatible VM.

## Toolchain

FTEQCC package 3343+svn3400-4; compiler version in stdout

## Procedure

fteqcc; load progs.dat in a compatible Quake VM and call worldspawn.

## Expected result

Compilation without errors; worldspawn emits Hello, World! in the Quake runtime.

## Status

syntax verified; behavioral verification pending.

Builtin #23 is bprint of the Quake VM; the real compiler can check the bytecode, but does not simulate the builtin.

Real check 2026-10-08T13:16:51.441635+00:00: [log](verification/result.json).
The log includes SHA-256 of sources/checker, versions, commands, exit codes, stdout/stderr and the scope of the check.

Remaining requirements:
- Quake VM fixture not available; native execution pending.

## Primary sources

- [https://github.com/fte-team/fteqw](https://github.com/fte-team/fteqw)
- [https://github.com/id-Software/Quake/blob/master/WinQuake/pr_cmds.c](https://github.com/id-Software/Quake/blob/master/WinQuake/pr_cmds.c)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.qc` | [hello.qc](hello.qc) Syntax and behavior verified |

</details>
