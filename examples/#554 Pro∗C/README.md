# #554 Pro*C

## Verification status

Syntax and behavior: **pending**. The Oracle Pro*C/C++ precompiler, the official toolchain, has not run this sample. Since 2026-12-17 the corpus counts only a language's official or reference toolchain as verification. The PostgreSQL ECPG run recorded below used an independent, unofficial implementation, so it is kept as reference evidence and is not counted (reopened on 2026-12-18).

## Reference run on November 18, 2026 (unofficial, not counted)

The compatible embedded-SQL precompiler translated the unmodified source and preserved its declared C host variable. Running the generated executable printed the exact greeting.

Run `ecpg -C ORACLE -o hello.c hello.pc; cc -I<ecpg include> hello.c -lecpg -o hello; ./hello`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry and order from reference/languages.yml. The source and fixtures are original.

## Goal

Precompilare Pro*C e stampare la variabile host greeting=Hello, World!.

EXEC SQL BEGIN/END DECLARE SECTION gives greeting to a Pro*C host variable. The program does not require a query or an Oracle connection for greeting; the precompiler remains necessary to control the directives.

## Toolchain and reproduction

Oracle Pro*C/C++ precompiler e compiler C; versioni da registrare

Commands from the example folder; use tools installed in PATH and a temporary copy for build/output. The test dependencies are isolated in work.

```text
proc iname=hello.pc; cc hello.c -o hello
```

```text
./hello
```

## Expected result and status

Hello, World! seguito da newline; exit0.

Artifact created: yes. syntax verified: no. behavior verified: no.

Documented source; no original parser/compiler/runtime performed for this item.

Commitments: Precompiler Oracle Pro*C unavailable; GCC on the C alone does not verify the EXEC SQL directives.

## Primary sources

- https://docs.oracle.com/en/database/oracle/oracle-database/19/lnpcc/c-c-programmers-guide.pdf

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.pc` | [hello.pc](hello.pc) created; verification pending (unofficial reference run only) |

</details>
