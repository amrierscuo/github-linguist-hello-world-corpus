# 0756: Visual Basic 6.0: `.Dsr`

Third-party ActiveX designer saved by the Visual Basic 6.0 IDE. It is not a Hello World program.

Provenance: upstream file from Apache OpenOffice (`main/migrationanalysis/src/wizard`), byte-identical. The same `Wizard.Dsr` is a Linguist sample for Visual Basic 6.0. No original `.Dsr` could be produced, because the VB6 IDE is no longer sold or distributed. This exception to the original-example rule is recorded here and in `source_provenance.json`.

Main artifact: `Wizard.Dsr`, an Add-In designer (`Begin {AC0714F6-3D04-11D1-AE7D-00A0C90F26F4}`) with its VB6 class code.

Supporting files:

- `Wizard.DCA`: the binary designer cache that VB6 writes next to the `.Dsr`, byte-identical to upstream.
- `LICENSE-Apache-OpenOffice-Apache-2.0.txt`: full Apache License 2.0 text.
- `source_provenance.json`: upstream commit, license and SHA-256 of both files.

Control provided, from the folder of the variant:

```text
VB6 IDE: add Wizard.Dsr to an Add-In project (it also needs Wizard.frm and Wizard.bas from the upstream folder) and compile
```

Expected result: the IDE loads the AnalysisWizard Add-In designer without errors.

Status: genuine third-party artifact; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

## License

Copyright The Apache Software Foundation. Licensed under the Apache License, Version 2.0; see `LICENSE-Apache-OpenOffice-Apache-2.0.txt`. The ASF header at the top of `Wizard.Dsr` is kept unchanged.

Primary sources:

- [https://github.com/apache/openoffice/tree/trunk/main/migrationanalysis/src/wizard](https://github.com/apache/openoffice/tree/trunk/main/migrationanalysis/src/wizard)
- [https://github.com/github-linguist/linguist/tree/main/samples/Visual%20Basic%206.0](https://github.com/github-linguist/linguist/tree/main/samples/Visual%20Basic%206.0)
- [https://learn.microsoft.com/en-us/previous-versions/visualstudio/visual-basic-6/visual-basic-6-support-policy](https://learn.microsoft.com/en-us/previous-versions/visualstudio/visual-basic-6/visual-basic-6-support-policy)
