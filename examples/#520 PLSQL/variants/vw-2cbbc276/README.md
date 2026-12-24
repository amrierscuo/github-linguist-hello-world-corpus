# 0520: PLSQL: `.vw`

## Latest recorded verification

**Syntax and behavior verified** for `.vw`. Oracle AI Database 26ai Free 23.26.4 ran @hello.vw then SELECT message FROM corpus_greeting; in an empty schema and printed exactly Hello, World!, with no compilation errors. [Recorded evidence](../../verification/native_20261213_oracle_free_plsql.json).

Role: Oracle SQL view: projection of the greeting, not an anonymous block.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: Oracle Database and SQL*Plus. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
Oracle schema temporaneo: @hello.vw; SELECT message FROM corpus_greeting
```

Expected result: Hello, World! with no compilation errors.

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.

SHA-256 of variant files:

- `hello.vw`: `a065b7b395c301f6d8081a3738feb91b8be2a94cd1fa311b440a34c1c87545bf`

Primary sources:

- https://docs.oracle.com/en/database/oracle/oracle-database/19/sqlrf/CREATE-VIEW.html
- https://docs.oracle.com/en/database/oracle/oracle-database/23/arpls/DBMS_OUTPUT.html
