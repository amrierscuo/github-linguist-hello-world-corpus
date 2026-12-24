# 0785: XML: `.sch`

ISO Schematron with assertion on the original document.

Origin: original example written for the role of this suffix.

Main artifact: `hello.sch`.

Planned check, from the variant folder:

```text
lxml.isoschematron.Schematron: validate greeting.xml
```

Expected result: schema accepted and assertion valid

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://www.w3.org/TR/xml/](https://www.w3.org/TR/xml/)
- [https://schematron.com/document/3425.html](https://schematron.com/document/3425.html)
