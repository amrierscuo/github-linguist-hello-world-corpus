# 0570: Python: `.gypi`

The GYP configuration uses Python literal syntax and is not arbitrary executable Python code.

Provenience: original example written for the role of this suffix.

Main artifact: `hello.gypi`.

Control provided, from the folder of the variant:

```text
gyp hello.gyp (or include hello.gypi in a GYP configuration); build in work
```

Expected result: original greeting variable/configuration.

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://gyp.gsrc.io/docs/InputFormatReference.md](https://gyp.gsrc.io/docs/InputFormatReference.md)
