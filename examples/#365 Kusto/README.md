# #365 Kusto

## Verified on December 18, 2026 with the Kusto emulator

Microsoft's Kusto emulator for Linux (Azure Data Explorer engine 1.0.9848.8634) ran the unchanged `hello.kql` on a GitHub-hosted Ubuntu 24.04 runner. The file was sent as is to the emulator's REST query endpoint, on its default database NetDefaultDB. The result was one table with one `string` column, `greeting`, and one row: Hello, World!. Syntax was also checked with Microsoft's Kusto.Language parser 12.4.1 ([evidence](verification/toolchain.json)). [Workflow run](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/50381851932) from [verify-official.yml](../../.github/workflows/verify-official.yml). [Evidence](verification/native_20261218_kusto_emulator.json).

## Earlier run on November 18, 2026 (chDB 3.7.1, unofficial, superseded)

ClickHouse’s KQL-compatible runtime evaluated the exact original query and returned the greeting under its declared column.

Run `python check.py with chDB dialect=kusto`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

[Earlier evidence](verification/toolchain.json).

<details>
<summary>Earlier instructions and evidence</summary>

Entry and canonical order of the corpus's `reference/languages.yml`. Sources and fixtures are original.

## Goal

Analyze Kusto and return, with the query engine, the greeting column containing Hello, World!.

The driver loads the original Microsoft assembly, uses ParseAndAnalyze and compares diagnostics. print and strcat are Kusto operators/functions; the parser verification does not query the service.

## Toolchain and reproduction

Microsoft.Azure.Kusto.Language 12.4.1; PowerShell 7 for the driver; query engine not set up

Commands in the example folder with the tools available in PATH. Use a temporary copy for build and output; test dependencies are isolated in work.

```text
pwsh -NoProfile -File verify.ps1 /path/to/Kusto.Language.dll
```

## Expected result and status

Parser and analyzer produce zero diagnostics; expected from the engine: a row greeting = Hello, World!.

Artifact created: yes. syntax verified: yes. behavior verified: no.

The `verification/toolchain.json` log records provenance and versions, SHA-256 of sources, actual commands, exit/stdout/stderr and test scope.

Blockers: Kusto engine unavailable; execution of the query pending.

## Primary sources

- https://learn.microsoft.com/en-us/kusto/query/print-operator
- https://learn.microsoft.com/en-us/kusto/query/strcat-function
- https://github.com/microsoft/Kusto-Query-Language

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.csl` | [hello.csl](variants/csl-341667e5/hello.csl) created; verification pending |
| `.kql` | [hello.kql](hello.kql) Syntax and behavior verified |

</details>
