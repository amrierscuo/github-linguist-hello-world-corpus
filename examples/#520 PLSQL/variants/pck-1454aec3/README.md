# 0520: PLSQL: `.pck`

## Latest recorded verification

**Syntax and behavior verified** for `.pck`. Oracle AI Database 26ai Free 23.26.4 ran @hello.pck then SELECT corpus_greeting.greeting FROM dual; in an empty schema and printed exactly Hello, World!, with no compilation errors. [Recorded evidence](../../verification/native_20261213_oracle_free_plsql.json).

Role: complete package script with specification and body, distinct from the individual spec/body files.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: Oracle Database and SQL*Plus. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
Test SQL*Plus: @hello.pck; SELECT corpus_greeting.greeting FROM dual
```

Expected result: Hello, World! with no compilation errors.

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.

SHA-256 of variant files:

- `hello.pck`: `45a13a5f73eaa6f1bae49ee8151b5577934a9ab08d762e3d0efb4293438e76ff`

Primary sources:

- https://docs.oracle.com/en/database/oracle/oracle-database/19/lnpls/plsql-packages.html
- https://docs.oracle.com/en/database/oracle/oracle-database/23/arpls/DBMS_OUTPUT.html
