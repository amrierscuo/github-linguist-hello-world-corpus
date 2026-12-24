# 0785: XML: `.dll.config`

.NET library/app config with appSettings; no fake assembly.

Origin: original example written for the role of this suffix.

Main artifact: `hello.dll.config`.

Planned check, from the variant folder:

```text
System.Configuration mapped configuration read, isolated file
```

Expected result: well-formed XML that preserves the greeting; schema/application import not verified

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://www.w3.org/TR/xml/](https://www.w3.org/TR/xml/)
- [https://learn.microsoft.com/en-us/dotnet/framework/configure-apps/file-schema/](https://learn.microsoft.com/en-us/dotnet/framework/configure-apps/file-schema/)
