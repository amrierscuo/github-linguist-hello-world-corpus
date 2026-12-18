# #637 SQLPL

## Verified on December 18, 2026 with IBM Db2 Community Edition 12.1.6.0

IBM Db2 Community Edition 12.1.6.0, in IBM's container image, ran the unchanged `hello.db2` with `db2 -tvf` on a GitHub-hosted Ubuntu 24.04 runner. The file's `--#SET TERMINATOR @` line set the statement terminator, and `CREATE PROCEDURE corpus_greeting` completed (DB20000I). `CALL corpus_greeting(?)` returned the output parameter GREETING = Hello, World!, return status 0. [Workflow run](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/50381851932) from [verify-official.yml](../../.github/workflows/verify-official.yml). [Evidence](verification/native_20261218_db2.json).

## Earlier run on November 18, 2026 (HSQLDB 2.7.4, unofficial, superseded)

The compatible SQL/PSM engine created the procedure and invoked it through JDBC. The registered OUT parameter returned the exact greeting.

Run `java -cp <HSQLDB 2.7.4 jar> Check.java`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry and order from reference/languages.yml. The source and fixtures are original.

## Goal

Create a SQL PL procedure that returns Hello, World! to a OUT parameter.

The @ terminator distinguishes the end of the body from its points and commas. The greeting is assigned to the OUT parameter; it serves a subsequent call to read it.

## Toolchain and reproduction

IBM Db2 SQL PL, versione da registrare

Commands from the example folder; use tools installed in PATH and a temporary copy for build/output. The test dependencies are isolated in work.

```text
db2 -td@ -vf hello.db2
```

## Expected result and status

The OUT greeting parameter applies Hello, World! after CALL corpus_greeting(?).

Artifact created: yes. syntax verified: no. behavior verified: no.

Documented source; no original parser/compiler/runtime performed for this item.

Commitments: unavailable test Db2; creazione/chiamata and hanging parser.

## Primary sources

- https://www.ibm.com/docs/en/db2-for-zos/12.0.0?topic=procedures-sql-procedure-body

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.sql` | [hello.sql](variants/sql-614f3a43/hello.sql) created; verification pending |
| `.db2` | [hello.db2](hello.db2) Syntax and behavior verified |

</details>
