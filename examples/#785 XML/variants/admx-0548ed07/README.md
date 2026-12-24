# 0785: XML: `.admx`

Original ADMX definition with category and companion ADML resource; no policy changed.

Origin: original example written for the role of this suffix.

Main artifact: `hello.admx`.

Planned check, from the variant folder:

```text
ADMX/ADML schema consumer: load pair in isolated test folder
```

Expected result: well-formed XML that preserves the greeting; schema/application import not verified

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://www.w3.org/TR/xml/](https://www.w3.org/TR/xml/)
- [https://learn.microsoft.com/en-us/previous-versions/windows/desktop/policy/administrative-template-xml-schema](https://learn.microsoft.com/en-us/previous-versions/windows/desktop/policy/administrative-template-xml-schema)
