# #699 TMDL

## Verified on December 18, 2026 with Power BI Desktop

Syntax: Microsoft's Tabular Object Model 19.84.1 loaded the unchanged `model.tmdl` and `tables/Greeting.tmdl` with `TmdlSerializer.DeserializeModelFromFolder`, and `Model.Validate()` reported no errors ([evidence](verification/native_20261218_tom_tmdl.json)). Behavior: Power BI Desktop 2.161.851.0 opened a Power BI project whose semantic model folder held byte-identical copies of the two files, and `EVALUATE ROW("Hello", Greeting[Hello])` against its Analysis Services engine 17.0.103.16 returned Hello, World! ([evidence](verification/native_20261218_power_bi_desktop.json)). The Greeting table has only the measure and no partition; Power BI Desktop loaded it without errors.

## Earlier run on November 19, 2026 (sidemantic 0.13.1 with DuckDB, unofficial, superseded)

Sidemantic loaded the unchanged TMDL project and its measure. The native DAX parser produced a typed constant string for the measure. The test selected that value as a string through a parameterized DuckDB query.

Run `python evaluate_measure.py`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave800_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `TMDL`, type `data`, language_id `769162295`.

Describe a TMDL tabular model with an original DAX measure that returns the greeting.

## Toolchain and reproduction

Required genuine Microsoft.AnalysisServices.Tabular TmdlSerializer compiler/runtime, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Requires Microsoft.AnalysisServices.Tabular TOM/TmdlSerializer and tabular engine for DAX.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
TmdlSerializer.DeserializeModelFromFolder(directory); in a compatible tabular engine evaluate the measure Greeting[Hello].
```

Expected result: Hello, World! in the compliant result, according to the framework described.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

Original model and table sources; parser/engine not available. No Power BI service or remote account required for future local verification.

Remaining requirements:

- Required Microsoft.AnalysisServices.Tabular TmdlSerializer toolchain and matching execution/format resources are not configured.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://learn.microsoft.com/en-us/analysis-services/tmdl/tmdl-overview?view=asallproducts-allversions](https://learn.microsoft.com/en-us/analysis-services/tmdl/tmdl-overview?view=asallproducts-allversions)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.tmdl` | [model.tmdl](model.tmdl), [Greeting.tmdl](tables/Greeting.tmdl) Syntax and behavior verified |

</details>
