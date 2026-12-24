# 0785: XML: `.wxs`

WiX3 product XML fixture with original GUID; no installation or simulated MSI.

Origin: original example written for the role of this suffix.

Main artifact: `hello.wxs`.

Planned check, from the variant folder:

```text
WiX3 candle/light local build only; native schema/feature checks pending
```

Expected result: well-formed XML that preserves the greeting; schema/application import not verified

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://www.w3.org/TR/xml/](https://www.w3.org/TR/xml/)
- [https://docs.firegiant.com/wix3/xsd/wix/](https://docs.firegiant.com/wix3/xsd/wix/)
