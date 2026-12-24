# 0676: SourcePawn: `.inc`

SourcePawn include with an include guard and a stock function.

Origin: original example written for the role of this suffix.

Main artifact: `hello.inc`.

Planned check, from the variant folder:

```text
spcomp main.sp -i . -o work/hello.smx; isolated SourceMod load
```

Expected result: server console Hello, World!

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://wiki.alliedmods.net/Introduction_to_SourcePawn_1.7](https://wiki.alliedmods.net/Introduction_to_SourcePawn_1.7)
- [https://www.sourcemod.net/](https://www.sourcemod.net/)
