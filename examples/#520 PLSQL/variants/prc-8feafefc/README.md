# 0520: PLSQL: `.prc`

## Latest recorded verification

**Syntax and behavior verified** for `.prc`. Oracle AI Database 26ai Free 23.26.4 ran @hello.prc then EXEC corpus_hello in an empty schema and printed exactly Hello, World!, with no compilation errors. [Recorded evidence](../../verification/native_20261213_oracle_free_plsql.json).

Role: PL/SQL stored procedure with DBMS_OUTPUT.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: Oracle Database and SQL*Plus. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
Test SQL*Plus: SET SERVEROUTPUT ON; @hello.prc; EXEC corpus_hello
```

Expected result: Hello, World! with no compilation errors.

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.

SHA-256 of variant files:

- `hello.prc`: `387a6fe5d402fcf975bcd53afd3f1c41aeb9aaf50bc576690703ba67afa9f8e9`

Primary sources:

- https://docs.oracle.com/en/database/oracle/oracle-database/19/lnpls/plsql-subprograms.html
- https://docs.oracle.com/en/database/oracle/oracle-database/23/arpls/DBMS_OUTPUT.html
