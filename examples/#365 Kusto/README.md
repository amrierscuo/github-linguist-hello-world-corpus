# #365 Kusto

## Verification status

Syntax: **verified** with Microsoft's Kusto.Language parser 12.4.1 ([evidence](verification/toolchain.json)). Behavior: **pending**: Azure Data Explorer or the Kusto emulator, the official toolchain, has not run this sample. Since 2026-12-17 the corpus counts only a language's official or reference toolchain as verification. The chDB 3.7.1 (ClickHouse KQL compatibility) run recorded below used an independent, unofficial implementation, so it is kept as reference evidence and is not counted (reopened on 2026-12-18).

## Reference run on November 18, 2026 (unofficial, not counted)

ClickHouse’s KQL-compatible runtime evaluated the exact original query and returned the greeting under its declared column.

Run `python check.py with chDB dialect=kusto`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

[Earlier evidence](verification/toolchain.json).

<details>
<summary>Earlier instructions and evidence</summary>

Voice and canonical order of the `reference/languages.yml` of the corpus.Sources and fixtures are original.

## Goal

Analyze Kusto and return, with the query engine, the greeting column containing Hello, World!.

The driver loads the original Microsoft assembly, uses ParseAndAnalyze and compares diagnostics. print and strcat are operatori/funzioni Kusto; the parser verification does not query the service.

## Toolchain and reproduction

Microsoft.Azure.Kusto.Language12.4.1; PowerShell7 for the driver; query engine not prepared

Commands in the example folder with the tools available in PATH. Use a temporary copy for build and output; test dependencies are isolated in work.

```text
pwsh -NoProfile -File verify.ps1 /path/to/Kusto.Language.dll
```

## Expected result and status

Parser and analyzer produce zero diagnostics; expected engine: a greeting line= Hello, World!.

Artifact created: yes. syntax verified: yes. behavior verified: no.

The `verification/toolchain.json` log records provenance and versions, SHA-256 of sources, actual commands, exit/stdout/stderr and test scope.

Commitments: Motor Kusto unavailable; execution of the pending query.

## Primary sources

- https://learn.microsoft.com/en-us/kusto/query/print-operator
- https://learn.microsoft.com/en-us/kusto/query/strcat-function
- https://github.com/microsoft/Kusto-Query-Language

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.csl` | [hello.csl](variants/csl-341667e5/hello.csl) created; verification pending |
| `.kql` | [hello.kql](hello.kql) syntax verified; behavior pending (unofficial reference run only) |

</details>
