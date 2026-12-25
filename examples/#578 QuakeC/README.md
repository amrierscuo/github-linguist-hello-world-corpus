# #578 QuakeC

## Verification status

Syntax and behavior: **verified** on December 25, 2026 with id Software's qcc and Quake 1.09.

## Official run on December 25, 2026

QuakeC is the language that id Software made for the rules of Quake. id's own compiler, `qcc`, compiled the unchanged files, and id's own engine played the result. Both were built from the source that id published:

```text
$ qcc
$ quake.x11 -mem 64 -game hello +exec greet.cfg
VERSION 1.09 SERVER (48842 CRC)
LQ Player entered the game
Hello, World!
```

The engine refused the former version of the sample: progs.dat system vars have been modified, progdefs.h is out of date. The compiler refused a copy without a semicolon: expected ;, found }. In a copy that greets at once, without the second of waiting, the greeting did not arrive. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51847328682/job/160291895938) and [commands, output and SHA-256](verification/native_20261225_official.json).

Limits:

- The sample was corrected on this day. The former version greeted before any player was connected, and it did not have the system variables that the engine requires.
- `defs.qc` is new. It declares the variables that the engine shares with every game.
- The start map, the graphics and the player model come from LibreQuake, a free replacement for Quake's own files.
- The engine's C code was built without its assembly parts, its sound and its network. `greet.cfg` belongs to the check: it starts the map, keeps the greeting on the screen longer than the usual three seconds and saves the picture.

![A corridor in Quake's first-person view, with Hello, World! at the top left](verification/native_20261225_official.png)

Complete screen of id Software's Quake engine 1.09, enlarged three times, with the greeting of the sample at the top. The map and the graphics come from LibreQuake 0.09 beta.

Quake engine, © 1996-1997 Id Software, Inc., GNU GPL 2.0 or later. Map and graphics, © 2019-2023 Contributors to the LibreQuake project, BSD 3-Clause License. The full notice is kept with the image. The image is excluded from the project's MIT License. [LibreQuake notice](../../site/screenshots/LibreQuake-BSD-3-Clause.txt).

## Reference run on November 19, 2026 (unofficial, not counted)

GMQCC, an independent compiler, compiled the former version of the sample, and its small virtual machine ran it. [Evidence](verification/native_20261119_wave756_main.json), [earlier evidence](verification/result.json).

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

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.qc` | [hello.qc](hello.qc) and [defs.qc](defs.qc) verified |
