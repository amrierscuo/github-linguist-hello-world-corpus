# 0785: XML: `.slnx`

Visual Studio solution XML fixture with original folder; no external project.

Origin: original example written for the role of this suffix.

Main artifact: `hello.slnx`.

Planned check, from the variant folder:

```text
dotnet sln hello.slnx list in an isolated folder
```

Expected result: well-formed XML that preserves the greeting; schema/application import not verified

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://www.w3.org/TR/xml/](https://www.w3.org/TR/xml/)
- [https://learn.microsoft.com/en-us/dotnet/core/tools/dotnet-sln](https://learn.microsoft.com/en-us/dotnet/core/tools/dotnet-sln)
