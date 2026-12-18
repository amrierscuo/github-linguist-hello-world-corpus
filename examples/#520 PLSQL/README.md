# #520 PLSQL

## Verified on December 13, 2026 with Oracle AI Database 26ai Free

Oracle AI Database 26ai Free 23.26.4 ran the unchanged `hello.sql` and all 15 variants in an empty schema; each printed exactly Hello, World! with no compilation errors. [Evidence](verification/native_20261213_oracle_free_plsql.json).

## Earlier run on November 18, 2026 (MariaDB ORACLE mode, unofficial, superseded)

The published Oracle-compatible engine executed the unchanged anonymous PL/SQL block. A fixture package captured the argument that the original block passed to DBMS_OUTPUT.PUT_LINE.

Run `mariadb < sql-check.sql in the isolated Oracle-mode test database`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Perform an Oracle PL/SQL block and read the DBMS_OUTPUT buffer.

Canonical type `programming`, language_id `273`.

Suggested toolchain: Oracle Database and SQL *Plus.

From the example directory:

```sh
sqlplus <connessione-di-prova> @hello.sql
```

Expected result: DBMS_OUTPUT contains Hello, World!.

SET SERVEROUTPUT is a SQL *Plus directive; no tables or data mutations are required.

Initial state: created; syntax and behavioral verification pending. Oracle Test database and SQL*Plus clients not available.

Sources:

- [Oracle DBMS_OUTPUT](https://docs.oracle.com/en/database/oracle/oracle-database/23/arpls/DBMS_OUTPUT.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.pls` | [hello.pls](variants/pls-3dffc841/hello.pls) Syntax and behavior verified |
| `.bdy` | [hello.bdy](variants/bdy-4c34a409/hello.bdy) Syntax and behavior verified |
| `.ddl` | [hello.ddl](variants/ddl-8bc7bf69/hello.ddl) Syntax and behavior verified |
| `.fnc` | [hello.fnc](variants/fnc-45334aa2/hello.fnc) Syntax and behavior verified |
| `.pck` | [hello.pck](variants/pck-1454aec3/hello.pck) Syntax and behavior verified |
| `.pkb` | [hello.pkb](variants/pkb-3cd1ab70/hello.pkb) Syntax and behavior verified |
| `.pks` | [hello.pks](variants/pks-3b8251b6/hello.pks) Syntax and behavior verified |
| `.plb` | [hello.plb](variants/plb-60ff9d11/hello.plb) Syntax and behavior verified |
| `.plsql` | [hello.plsql](variants/plsql-b119d779/hello.plsql) Syntax and behavior verified |
| `.prc` | [hello.prc](variants/prc-8feafefc/hello.prc) Syntax and behavior verified |
| `.spc` | [hello.spc](variants/spc-3e58c266/hello.spc) Syntax and behavior verified |
| `.sql` | [hello.sql](hello.sql), [spec.sql](variants/bdy-4c34a409/spec.sql), [spec.sql](variants/pkb-3cd1ab70/spec.sql), [body.sql](variants/pks-3b8251b6/body.sql), [body.sql](variants/spc-3e58c266/body.sql), [spec.sql](variants/tpb-372a8945/spec.sql), [body.sql](variants/tps-599a8ac3/body.sql) Syntax and behavior verified |
| `.tpb` | [hello.tpb](variants/tpb-372a8945/hello.tpb) Syntax and behavior verified |
| `.tps` | [hello.tps](variants/tps-599a8ac3/hello.tps) Syntax and behavior verified |
| `.trg` | [hello.trg](variants/trg-cb798897/hello.trg) Syntax and behavior verified |
| `.vw` | [hello.vw](variants/vw-2cbbc276/hello.vw) Syntax and behavior verified |

</details>
