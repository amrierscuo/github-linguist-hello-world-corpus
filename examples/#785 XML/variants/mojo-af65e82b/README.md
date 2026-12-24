# 0785: XML: `.mojo`

Fixtures of the XML language for suffix .mojo associated with application XML metadata. The payload is original well-formed XML; it does NOT represent the proprietary scheme or an export that can be imported from that application.

Origin: original example written for the role of this suffix.

Main artifact: `hello.mojo`.

Planned check, from the variant folder:

```text
XML parser: parse hello.mojo and assert fixture/greeting text; native application schema NOT checked
```

Expected result: readable XML payload and greeting Hello, World!; application compatibility not declared

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://www.w3.org/TR/xml/](https://www.w3.org/TR/xml/)
