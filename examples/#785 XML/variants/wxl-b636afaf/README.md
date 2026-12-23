# 0785: XML: `.wxl`

WiX3 XML localization with original string.

Provenience: original example written for the role of this suffix.

Main artifact: `hello.wxl`.

Control provided, from the folder of the variant:

```text
WiX3 light -loc hello.wxl in local test build
```

Expected result: localized Greeting == Hello, World!.

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://www.w3.org/TR/xml/](https://www.w3.org/TR/xml/)
- [https://docs.firegiant.com/wix3/xsd/wixloc/](https://docs.firegiant.com/wix3/xsd/wixloc/)
