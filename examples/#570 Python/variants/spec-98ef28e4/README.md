# 0570: Python: `.spec`

Spec file PyInstaller for an executable original console.

Origin: original example written for the role of this suffix.

Main artifact: `hello.spec`.

Planned check, from the variant folder:

```text
pyinstaller --workpath work/build --distpath work/dist hello.spec
```

Expected result: original executable prints Hello, World!

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://pyinstaller.org/en/stable/spec-files.html](https://pyinstaller.org/en/stable/spec-files.html)
