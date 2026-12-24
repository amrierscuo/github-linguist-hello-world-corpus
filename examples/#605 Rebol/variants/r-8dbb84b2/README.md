# 0605: Rebol: `.r`

## Latest recorded verification

**Syntax and behavior verified** for `.r`. Rebol/Bulk original interpreter executes the exact variant filename as a console program. [Recorded evidence](../../verification/native_20261104_followup_2e72.json).

Textual variation of the same format, with canon suffix .r.

Origin: copy of the original `examples/#605 Rebol/hello.reb` file.

Main artifact: `hello.r`.

Planned check, from the variant folder:

```text
rebol3 hello.r
```

Expected result: Hello, World! in the output or in the conforming data, according to the described scope.

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://github.com/Oldes/Rebol3](https://github.com/Oldes/Rebol3)
