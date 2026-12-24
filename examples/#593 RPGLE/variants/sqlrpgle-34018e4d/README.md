# 0593: RPGLE: `.sqlrpgle`

Free-form RPG with embedded SQL; requires the IBM i SQL precompiler.

Origin: original example written for the role of this suffix.

Main artifact: `hello.sqlrpgle`.

Planned check, from the variant folder:

```text
IBM i CRTSQLRPGI OBJ(TESTLIB/HELLO) SRCSTMF(hello.sqlrpgle); CALL TESTLIB/HELLO
```

Expected result: display Hello, World!

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://www.ibm.com/docs/en/i/7.5.0?topic=applications-coding-sql-statements-in-ile-rpg](https://www.ibm.com/docs/en/i/7.5.0?topic=applications-coding-sql-statements-in-ile-rpg)
