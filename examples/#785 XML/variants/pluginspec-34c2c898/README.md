# 0785: XML: `.pluginspec`

Original Qt Creator plugin descriptor fixture; no invented library/binary plugin.

Origin: original example written for the role of this suffix.

Main artifact: `hello.pluginspec`.

Planned check, from the variant folder:

```text
Qt Creator descriptor parser only; binary plugin absent
```

Expected result: well-formed XML that preserves the greeting; schema/application import not verified

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://www.w3.org/TR/xml/](https://www.w3.org/TR/xml/)
- [https://doc.qt.io/qtcreator-extending/plugin-specifications.html](https://doc.qt.io/qtcreator-extending/plugin-specifications.html)
