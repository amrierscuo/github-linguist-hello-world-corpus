# 0520: PLSQL: `.tps`

## Latest recorded verification

**Syntax and behavior verified** for `.tps`. Oracle AI Database 26ai Free 23.26.4 ran @hello.tps then @body.sql then SELECT corpus_greeting('World').greeting() FROM dual; in an empty schema and printed exactly Hello, World!, with no compilation errors. [Recorded evidence](../../verification/native_20261213_oracle_free_plsql.json).

Role: PL/SQL object type specification; method declaration.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: Oracle Database and SQL*Plus. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
Isolated Oracle schema: @hello.tps; @body.sql; SELECT corpus_greeting('World').greeting() FROM dual
```

Expected result: Hello, World! with no compilation errors.

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.

SHA-256 of variant files:

- `body.sql`: `5db31c9025f7b67703917765657beb9a3bdcb0026b7914b1f5bc0abc2714881d`
- `hello.tps`: `46d2c6fc2d3679f20679adba899888e35f962b6b096af4014e456c64f3d2430f`

Primary sources:

- https://docs.oracle.com/en/database/oracle/oracle-database/19/lnpls/overview-of-pl-sql-object-types.html
- https://docs.oracle.com/en/database/oracle/oracle-database/23/arpls/DBMS_OUTPUT.html
