# 0785: XML: `.adml`

Resource ADML with original stringTable, distinct from ADMX definitions.

Origin: original example written for the role of this suffix.

Main artifact: `hello.adml`.

Planned check, from the variant folder:

```text
ADMX/ADML schema consumer: load resource document locally
```

Expected result: well-formed XML that preserves the greeting; schema/application import not verified

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://www.w3.org/TR/xml/](https://www.w3.org/TR/xml/)
- [https://learn.microsoft.com/en-us/previous-versions/windows/desktop/policy/administrative-template-xml-schema](https://learn.microsoft.com/en-us/previous-versions/windows/desktop/policy/administrative-template-xml-schema)
