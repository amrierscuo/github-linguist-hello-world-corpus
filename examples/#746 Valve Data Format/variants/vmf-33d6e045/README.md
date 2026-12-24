# 0746: Valve Data Format: `.vmf`

Valve Map Format with original worldspawn and metadata message; not generic renamed KeyValues file.

Origin: original example written for the role of this suffix.

Main artifact: `hello.vmf`.

Planned check, from the variant folder:

```text
Hammer: open hello.vmf in an isolated project; inspect worldspawn message
```

Expected result: message == Hello, World!; no geometry/game started

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://developer.valvesoftware.com/wiki/Valve_Map_Format](https://developer.valvesoftware.com/wiki/Valve_Map_Format)
