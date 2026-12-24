# 0785: XML: `.vssettings`

Fixtures of XML language for .vssettings suffix associated with Visual Studio settings. The payload is a well-formed original XML; it does NOT represent the proprietary scheme or an exportable from that application.

Origin: original example written for the role of this suffix.

Main artifact: `hello.vssettings`.

Planned check, from the variant folder:

```text
XML parser: parse hello.vssettings and assert fixture/greeting text; native application schema NOT checked
```

Expected result: readable XML payload and greeting Hello, World!; application compatibility not declared

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://www.w3.org/TR/xml/](https://www.w3.org/TR/xml/)
