# #386 Linear Programming

Solve an original LP whose excellent Hello, World! encoding in ASCII.

## Toolchain

GLPSOL--GLPK LP/MIP Solver 5.0; Python stdlib result reader

## Commands and procedure

glpsol --lp hello.lp --write build/solution.txt --output build/report.txt; python verify.py build/solution.txt

## Expected result

Status OPTIMAL; 13 variables take the lower ASCII codes and decode Hello, World!.

## Status

syntax and behavior verified.

The objective minimizes the sum of 13 variables, each in an interval [ASCII, ASCII+1]. The complete constraint keeps the sum at least at the value of the characters. GLPK parses the LP format and actually solves the problem; verify.py reads the native solution, checks optimality/integrality and decodes the values.

Actual verification of 2026-10-08T12:48:20.311924+00:00 on WSL GLPK + Windows Python: [log](verification/result.json).
The log keeps the SHA-256 of sources and checker, the actual versions and commands, exit codes, stdout/stderr and test limits.

## Primary sources

- [https://www.gnu.org/software/glpk/](https://www.gnu.org/software/glpk/)
- [https://www.gnu.org/software/glpk/glpk.html](https://www.gnu.org/software/glpk/glpk.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.lp` | [hello.lp](hello.lp) verified |
