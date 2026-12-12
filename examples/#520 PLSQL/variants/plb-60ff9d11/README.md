# 0520: PLSQL: `.plb`

## Latest recorded status

**Artifact created; syntax and behavior not yet verified.** hello.plb is the output of Oracle's PL/SQL Wrapper 23.26.4 (wrap iname=hello.sql oname=hello.plb) for the corpus procedure in variants/prc-8feafefc/hello.prc; two runs gave the same bytes. The wrapper is not a syntax checker: it also wrapped copies with a missing semicolon, so syntax and behavior stay unverified until the file is loaded into an Oracle Database and corpus_hello is run. [Creation record](../../verification/creation_20261213_oracle_wrap_plb.json).

File: [hello.plb](hello.plb).

Check still to run: In SQL*Plus connected to Oracle Database: SET SERVEROUTPUT ON, @hello.plb, then EXEC corpus_hello.

<details>
<summary>Earlier status</summary>

Role: Variant with ruolo/formato distinct from the main source.

Provenience: Only block documentation; no artifact with required extension was manufactured.

Required toolchain: Oracle Database e SQL*Plus. The exact toolchain version for this variant was not verified in this batch.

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
