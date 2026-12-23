# #683 Stata

Canonical entry `Stata`, type `programming`, language_id `358`.

Run a Stata do-file with a local macro and `display`.

## Status

Syntax and behavior: **pending**. StataCorp Stata, the official runtime, is proprietary and has not run this sample. Since 2026-12-17 the corpus counts only a language's official or reference toolchain as verification, so the OpenStat run below is kept as reference evidence and is not counted.

Official check to run when a Stata license is available: `stata -b do hello.do`, then confirm that the log shows `Hello, World!`.

## Reference run with an unofficial interpreter

The unchanged main sample was executed by OpenStat 0.1.0, an independent, unofficial Stata-style interpreter from [GitHub](https://github.com/dgonzalezgonzalez/OpenStat/commit/1efb719f11e5a69b9dff3d5cb55e6260182ed95d). It accepted the sample's `version 18`, `clear`, `local`, and `display` commands and returned `Hello, World!` with exit code 0.

This check covers the commands in this sample within OpenStat's bounded interpreter. It is not a test of StataCorp's official runtime and does not establish general Stata compatibility. The official runtime remains untested.

From the OpenStat checkout, run:

```text
python -m openstat --batch "<corpus>/examples/#683 Stata/hello.do" --json "<temporary-directory>/result.json" --cwd <temporary-directory>
```

Expected result: exit code 0 and `Hello, World!` in the OpenStat report.

## Status and evidence

Artifact **created**; syntax and behavior **pending** (OpenStat reference run only). The earlier [native tool availability check](verification/native.json) records that Stata itself was not installed. The [OpenStat run record](verification/openstat_20261215.json) contains the tool version, Git commit, commands, timestamps, exit codes, output reports and SHA-256 values.

## Primary sources

- [https://www.stata.com/manuals/pdisplay.pdf](https://www.stata.com/manuals/pdisplay.pdf)
- [OpenStat independent interpreter, exact source commit](https://github.com/dgonzalezgonzalez/OpenStat/commit/1efb719f11e5a69b9dff3d5cb55e6260182ed95d)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.do` | [hello.do](hello.do), [main.do](variants/doh-7967ee57/main.do) created; verification pending (OpenStat [reference run](verification/openstat_20261215.json) only) |
| `.ado` | [hello.ado](variants/ado-34dc7b88/hello.ado) created; verification pending |
| `.doh` | [hello.doh](variants/doh-7967ee57/hello.doh) created; verification pending (OpenStat [reference run](verification/openstat_20261215.json) only) |
| `.ihlp` | [hello.ihlp](variants/ihlp-05facafd/hello.ihlp) created; verification pending |
| `.mata` | [hello.mata](variants/mata-3f9d2836/hello.mata) created; verification pending |
| `.matah` | [hello.matah](variants/matah-70401489/hello.matah) created; verification pending |
| `.sthlp` | [hello.sthlp](variants/sthlp-90c77a77/hello.sthlp) created; verification pending |
