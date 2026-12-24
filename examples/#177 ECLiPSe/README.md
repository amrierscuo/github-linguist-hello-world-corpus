# #177 ECLiPSe

Load a main predicate in ECLiPSe Prolog and run printf of the greeting.

## Toolchain

Official ECLiPSe CLP 7.2

## Commands and procedure

eclipse -e "get_flag(version, V), writeln(V)"; eclipse -b hello.ecl -e main

## Expected result

Load exit 0; main writes Hello, World! plus newline, exit 0.

## Status

syntax and behavior verified.

Official native ECLiPSe CLP runtime. The portable distribution uses ECLIPSEDIR to find its own kernel and libraries. %n is the format control for the newline; no dependency on HPCC.

Actual verification of 2026-10-08T12:01:23.327370+00:00 on WSL Ubuntu 24.04.3 x86_64: [log](verification/result.json).
Hashes of sources/checker, actual versions and commands, exit codes, stdout/stderr and test limits are in the log.

## Primary sources and format reference

- [https://eclipseclp.org/](https://eclipseclp.org/)
- [https://www.eclipseclp.org/doc/bips/kernel/ioterm/printf-2.html](https://www.eclipseclp.org/doc/bips/kernel/ioterm/printf-2.html)
- [https://eclipseclp.org/Distribution/Builds/7.2_13/x86_64_linux/](https://eclipseclp.org/Distribution/Builds/7.2_13/x86_64_linux/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.ecl` | [hello.ecl](hello.ecl) verified |
