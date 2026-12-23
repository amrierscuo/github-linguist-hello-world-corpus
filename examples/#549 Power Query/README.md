# #549 Power Query

## Verified on December 18, 2026 with Power Query in Excel

Power Query in Microsoft 365 Excel 16.0.20625.20232 (mashup engine 2.160.1228.0) loaded the unchanged `hello.pq` as a workbook query. Refreshing it returned a one-row table whose value is Hello, World!. [Evidence](verification/native_20261218_excel_power_query.json).

## Earlier run on November 19, 2026 (pqtools 0.8.0, unofficial, superseded)

The compatible M interpreter evaluated the original let bindings and text concatenation, returning the exact greeting as the query result.

Run `pq eval hello.pq`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave756_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry and order from reference/languages.yml. The source and fixtures are original.

## Goal

Evaluate an expression PowerQuery M and get Hello, World!.

The alloy Audience and Greeting; & concatenates strings and in returns the value. The program is M, distinguished from PowerShell.

## Toolchain and reproduction

Original PowerQuery M engine; version to be recorded

Commands from the example folder; use tools installed in PATH and a temporary copy for build/output. The test dependencies are isolated in work.

```text
Caricare hello.pq in una query vuota PowerQuery e valutare.
```

## Expected result and status

Result string Hello, World!.

Artifact created: yes. syntax verified: no. behavior verified: no.

Documented source; no original parser/compiler/runtime performed for this item.

Commitments: Engine PowerQuery not prepared; parsing/evaluation pendants.

## Primary sources

- https://learn.microsoft.com/en-us/powerquery-m/m-spec-introduction
- https://learn.microsoft.com/en-us/powerquery-m/m-spec-consolidated-grammar

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.pq` | [hello.pq](hello.pq) Syntax and behavior verified |

</details>
