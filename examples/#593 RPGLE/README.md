# #593 RPGLE

## Verification status

Syntax and behavior: **verified** on 2026-12-22 with IBM ILE RPG V7R5M0 (5770WDS) on IBM i 7.5. The run used [PUB400.COM](https://pub400.com/), a public IBM i server with free accounts. The unchanged sample compiles with severity 00 and the job log shows `DSPLY  Hello, World!`.

![Compile and run in Command Entry](verification/native_20261222_ibm_i_7_5.png)

To repeat the check, copy `hello.rpgle` to the server and run these commands in a 5250 session, with your own library and path:

```text
CALL QCMD
CRTBNDRPG PGM(MYLIB/HELLO) SRCSTMF('/home/USER/hello.rpgle') TGTCCSID(37)
CALL PGM(MYLIB/HELLO)
```

Then press F10 to include detailed messages. `DSPLY` writes to the job log, so the greeting may not stay on the screen by itself.

`TGTCCSID` must match the character set of your session. A first run without it was compiled for CCSID 500 and showed `Hello, World|` in a CCSID 37 session, because the two sets use the same code for `!` and `|`. The source was not changed.

[Compiler version, commands, both runs and SHA-256](verification/native_20261222_ibm_i_7_5.json).

## Reference run on November 19, 2026 (unofficial, not counted)

The compatible RPGLE interpreter loaded the complete source. Its DSPLY sink emitted the exact greeting.

Run `java -cp <JaRIKo dependencies> RunRpg.java <source directory>`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave800_main.json).

[Prior attempt](verification/native_20261119_wave800_prior_attempt.json).

<details>
<summary>Earlier instructions and evidence</summary>

Compile an RPGLE program and show the greeting with DSPLY.

Canonical type `programming`, language_id `609977990`.

Suggested toolchain: IBM i ILE RPG compiler.

From the example directory:

```sh
CRTBNDRPG PGM(TEST/HELLO) SRCSTMF(hello.rpgle)
CALL PGM(TEST/HELLO)
```

Expected result: DSPLY Hello, World! message.

Library and path names must be adapted for an IBM test.

Sources:

- [IBM RPG free form](https://www.ibm.com/docs/en/i/7.5.0?topic=specifications-fully-free-form-statements)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.rpgle` | [hello.rpgle](hello.rpgle) verified with IBM ILE RPG on IBM i 7.5 |
| `.sqlrpgle` | [hello.sqlrpgle](variants/sqlrpgle-34018e4d/hello.sqlrpgle) created; verification pending |

</details>
