# Stata verification on December 15, 2026

The unchanged #683 main sample ran in OpenStat 0.1.0, an independent, unofficial Stata-style interpreter from GitHub. It accepted `version 18`, `clear`, the local macro and `display`, returned exit code 0, and reported `Hello, World!`.

A second batch run executed the `.do` companion that includes the `.doh` header. It also returned exit code 0 and reported `Hello, World!`. The `.do` and `.doh` extension records now refer to this run. Other Stata extensions remain pending.

This verifies the sample within OpenStat's implemented subset. It does not claim that StataCorp's official runtime was tested or that OpenStat is a drop-in replacement. No GUI, popup or .NET runtime was used.

The corpus now has 833 main samples with syntax verified and 832 with behavior verified, out of 836. Four main samples remain semantically unresolved.

See the [full evidence record](../examples/%23683%20Stata/verification/openstat_20261215.json), the [Stata example instructions](../examples/%23683%20Stata/README.md), and the [OpenStat commit](https://github.com/dgonzalezgonzalez/OpenStat/commit/1efb719f11e5a69b9dff3d5cb55e6260182ed95d).

## Update on December 17, 2026

This run is no longer counted as verification. The corpus now counts only a language's official or reference toolchain, and OpenStat is an experimental, unofficial interpreter. #683 Stata and its `.do` and `.doh` records are pending again; the evidence record is kept as reference. The corpus has 832 main samples with verified syntax and 830 with verified behavior.
