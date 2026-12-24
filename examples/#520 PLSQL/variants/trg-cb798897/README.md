# 0520: PLSQL: `.trg`

## Latest recorded verification

**Syntax and behavior verified** for `.trg`. Oracle AI Database 26ai Free 23.26.4 ran @hello.trg then INSERT INTO corpus_events (message) VALUES (NULL); SELECT message FROM corpus_events; in an empty schema and printed exactly Hello, World!, with no compilation errors. [Recorded evidence](../../verification/native_20261213_oracle_free_plsql.json).

Role: Trigger PL/SQL test on a dedicated table; no real DB is modified in preparation.

Origin: Original source written for the specific role of the variant, using the mentioned documentation.

Required toolchain: Oracle Database and SQL*Plus. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, by the directory of the variant:

```text
Temporary Oracle schema: create corpus_events(message VARCHAR2(30)); @hello.trg; INSERT with a null value; SELECT message
```

Expected result: Row containing Hello, World! after trigger

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been subject to a new test of the original parser/compiler/runtime; the verifications of the main source are not inherited.

SHA-256 of variant files:

- `hello.trg`: `6cc616bc64aa4c04d9d3929b1a4145fe2ee63ec18908bb661cebb081e26f9ee8`

Primary sources:

- https://docs.oracle.com/en/database/oracle/oracle-database/19/lnpls/plsql-triggers.html
- https://docs.oracle.com/en/database/oracle/oracle-database/23/arpls/DBMS_OUTPUT.html
