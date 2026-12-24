# 0682: Starlark: `.bzl`

Chargeable Starlark module that returns greeting.

Origin: original example written for the role of this suffix.

Main artifact: `hello.bzl`.

Planned check, from the variant folder:

```text
Bazel/Starlark load("//:hello.bzl", "greeting"); print(greeting())
```

Expected result: value Hello, World!

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://bazel.build/rules/language](https://bazel.build/rules/language)
