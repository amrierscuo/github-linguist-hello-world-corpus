# 0520: PLSQL: `.fnc`

## Latest recorded verification

**Syntax and behavior verified** for `.fnc`. Oracle AI Database 26ai Free 23.26.4 ran @hello.fnc then SELECT corpus_greeting FROM dual; in an empty schema and printed exactly Hello, World!, with no compilation errors. [Recorded evidence](../../verification/native_20261213_oracle_free_plsql.json).

Role: stored PL/SQL greeting function.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: Oracle Database and SQL*Plus. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
Test SQL*Plus: @hello.fnc; SELECT corpus_greeting FROM dual
```

Expected result: Hello, World! with no compilation errors.

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.

SHA-256 of variant files:

- `hello.fnc`: `cf780ca738d44e7db6b6bf32a3939ad3895579089e5675843c65245eeea9b7c6`

Primary sources:

- https://docs.oracle.com/en/database/oracle/oracle-database/19/lnpls/plsql-subprograms.html
- https://docs.oracle.com/en/database/oracle/oracle-database/23/arpls/DBMS_OUTPUT.html
