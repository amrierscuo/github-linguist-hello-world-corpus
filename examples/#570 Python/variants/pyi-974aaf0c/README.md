# 0570: Python: `.pyi`

Type stub Python: describes the function, does not perform the body.

Origin: original example written for the role of this suffix.

Main artifact: `hello.pyi`.

Planned check, from the variant folder:

```text
mypy main.py --strict
```

Expected result: interface accepted and implementation returns the greeting

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://typing.python.org/en/latest/spec/distributing.html#stub-files](https://typing.python.org/en/latest/spec/distributing.html#stub-files)
