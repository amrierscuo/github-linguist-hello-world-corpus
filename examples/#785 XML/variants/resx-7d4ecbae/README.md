# 0785: XML: `.resx`

Textual .NET RESX resource, distinct from binary .resources output.

Origin: original example written for the role of this suffix.

Main artifact: `hello.resx`.

Planned check, from the variant folder:

```text
resgen hello.resx work/hello.resources or ResXResourceReader
```

Expected result: resource Greeting == Hello, World!

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://www.w3.org/TR/xml/](https://www.w3.org/TR/xml/)
- [https://learn.microsoft.com/en-us/dotnet/framework/resources/working-with-resx-files-programmatically](https://learn.microsoft.com/en-us/dotnet/framework/resources/working-with-resx-files-programmatically)
