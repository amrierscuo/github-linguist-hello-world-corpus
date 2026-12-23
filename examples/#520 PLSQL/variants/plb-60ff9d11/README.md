# 0520: PLSQL: `.plb`

## Latest recorded verification

**Syntax and behavior verified** for `.plb`. Oracle AI Database 26ai Free 23.26.4 ran @hello.plb then EXEC corpus_hello in an empty schema and printed exactly Hello, World!, with no compilation errors. [Recorded evidence](../../verification/native_20261213_oracle_free_plsql.json).

<details>
<summary>Earlier status</summary>

Role: Variant with ruolo/formato distinct from the main source.

Provenience: Only block documentation; no artifact with required extension was manufactured.

Required toolchain: Oracle Database and SQL*Plus. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, by the directory of the variant:

```text
Disponibilità del tool originale necessaria; consultare gli impedimenti.
```

Expected result: To check with the native format after the block resolution.

Individual status: artifact created `false`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- Output of the PL/SQL wrap utility, not ordinary text source. The original Oracle wrapper is not available: no wrapped sequence is manufactured.

Primary sources:

- https://docs.oracle.com/en/database/oracle/oracle-database/19/lnpls/wrapping-pl-sql-source-text-pl-sql-wrapper-utility.html
- https://docs.oracle.com/en/database/oracle/oracle-database/23/arpls/DBMS_OUTPUT.html

</details>
