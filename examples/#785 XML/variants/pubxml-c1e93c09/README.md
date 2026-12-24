# 0785: XML: `.pubxml`

Fixture MSBuild XML with PropertyGroup and Target; .pubxml extension retains the role of project/import/profile. Does not declare SDK/deployment/compiler configured vendor.

Origin: original example written for the role of this suffix.

Main artifact: `hello.pubxml`.

Planned check, from the variant folder:

```text
MSBuild hello.pubxml /t:Greeting (isolated process/project)
```

Expected result: well-formed XML that preserves the greeting; schema/application import not verified

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://www.w3.org/TR/xml/](https://www.w3.org/TR/xml/)
- [https://learn.microsoft.com/en-us/visualstudio/msbuild/msbuild-project-file-schema-reference](https://learn.microsoft.com/en-us/visualstudio/msbuild/msbuild-project-file-schema-reference)
