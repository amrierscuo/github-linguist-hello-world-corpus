# #702 TSQL

## Verified on December 18, 2026 with Microsoft SQL Server 2022 LocalDB

Microsoft SQL Server 2022 LocalDB 16.0.1000.6 (Express Edition engine) ran the unchanged `hello.sql` as one batch in a new instance and returned one row: column `greeting` (nvarchar) = Hello, World!. [Evidence](verification/native_20261218_sqlserver_localdb.json).

## Earlier run on November 18, 2026 (AlaSQL 4.23.1, unofficial, superseded)

The standalone compatible SQL engine ran the original T-SQL declaration and expression against an empty local context and returned one exact greeting.

Run `node run.cjs`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry and order from reference/languages.yml. The source and fixtures are original.

## Goal

Eseguire TSQL e restituire Hello, World! da SELECT.

The Unicode nvarchar variable is chained with the operator + of the TSQL dialect.

## Toolchain and reproduction

Microsoft SQL Server TSQL, versione da registrare

Commands from the example folder; use tools installed in PATH and a temporary copy for build/output. The test dependencies are isolated in work.

```text
sqlcmd -i hello.sql
```

## Expected result and status

A line, greeting = Hello, World!.

Artifact created: yes. syntax verified: no. behavior verified: no.

Documented source; no original parser/compiler/runtime performed for this item.

Commitments: SQL Server/sqlcmd not available; parser and hanging execution.

## Primary sources

- https://learn.microsoft.com/en-us/sql/t-sql/language-elements/string-operators-transact-sql?view=sql-server-2017

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.sql` | [hello.sql](hello.sql) Syntax and behavior verified |

</details>
