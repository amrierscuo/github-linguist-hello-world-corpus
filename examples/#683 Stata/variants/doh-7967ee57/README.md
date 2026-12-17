# 0683: Stata: `.doh`

Header Stata do-file caricato con include.

Provenience: original example written for the role of this suffix.

Artefatto principale: `hello.doh`.

From the OpenStat source checkout, run the companion `.do` file with this folder as its working directory:

```text
python -m openstat --batch "<corpus>/examples/#683 Stata/variants/doh-7967ee57/main.do" --json "<temporary-directory>/variant_result.json" --cwd "<corpus>/examples/#683 Stata/variants/doh-7967ee57"
```

Expected result: Hello, World!.

Status: syntax and behavior **pending**; StataCorp Stata has not run this file. Reference run only (not counted since 2026-12-17): OpenStat 0.1.0, an independent, unofficial Stata-style interpreter, included `hello.doh` and reported `Hello, World!` with exit code 0. This does not verify StataCorp's official runtime or general Stata compatibility. See the [run evidence](../../verification/openstat_20261215.json).

OpenStat is not a drop-in replacement for Stata. No GUI, popup or .NET runtime was used.

Primary sources:

- [https://www.stata.com/manuals/pdisplay.pdf](https://www.stata.com/manuals/pdisplay.pdf)
