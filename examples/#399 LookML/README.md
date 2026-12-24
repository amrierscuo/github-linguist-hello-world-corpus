# #399 LookML

## Verification status

Syntax and behavior: **pending**. Looker, the official toolchain, has not run this sample. Since 2026-12-17 the corpus counts only a language's official or reference toolchain as verification. The lkml 1.3.7 with SQLite run recorded below used an independent, unofficial implementation, so it is kept as reference evidence and is not counted (reopened on 2026-12-18).

## Reference run on November 19, 2026 (unofficial, not counted)

The compatible lkml parser loaded the original view. The test selected its declared greeting dimension by substituting the derived table alias for the documented TABLE reference and executing the resulting projected query in SQLite. The negative control confirms missing columns are rejected.

Run `python evaluate_view.py hello.view.lkml`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave756_main.json).

[Earlier evidence](verification/result.json).

<details>
<summary>Earlier instructions and evidence</summary>

Describe a LookML derived table that returns the greeting as a string dimension.

## Toolchain

Community lkml 1.3.7 LookML parser (unofficial); SQLite 3.51.0; Python 3.13.9

## Commands and procedure

python -m pip install -r requirements.txt; python verify.py; load the view in the Looker test project and query the greeting dimension

## Expected result

Parser accepts view/derived_table/dimension; SQL returns the greeting; Looker must validate and query the dimension.

## Status

syntax checked only with lkml (unofficial, not counted); behavioral verification pending.

lkml is an existing community parser, not a validator implemented here. SQLite executes the SQL extracted from the real AST and finds the greeting. The ${TABLE} substitution, connection and Looker semantics remain pending.

Actual verification of 2026-10-08T12:49:21.017261+00:00 on Windows x64: [log](verification/result.json).
The log keeps the SHA-256 of sources and checker, the actual versions and commands, exit codes, stdout/stderr and test limits.

Remaining requirements:
- Google Looker project/database connection and native validator/runtime pending.

## Primary sources

- [https://docs.cloud.google.com/looker/docs/reference/param-view-derived-table](https://docs.cloud.google.com/looker/docs/reference/param-view-derived-table)
- [https://github.com/joshtemple/lkml](https://github.com/joshtemple/lkml)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.lkml` | [hello.view.lkml](hello.view.lkml) created; verification pending (unofficial reference run only) |
| `.lookml` | [hello.lookml](variants/lookml-1f224142/hello.lookml) created; verification pending |

</details>
