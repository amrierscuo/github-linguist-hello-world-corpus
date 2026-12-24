# 0785: XML: `.clixml`

CLIXML serialization of a string; original parser/import still pending.

Origin: original example written for the role of this suffix.

Main artifact: `hello.clixml`.

Planned check, from the variant folder:

```text
PowerShell Import-Clixml hello.clixml; assert returned string
```

Expected result: well-formed XML that preserves the greeting; schema/application import not verified

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://www.w3.org/TR/xml/](https://www.w3.org/TR/xml/)
- [https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.utility/import-clixml](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.utility/import-clixml)
