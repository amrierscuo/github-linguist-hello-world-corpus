# #593 RPGLE

## Verification status

Syntax and behavior: **pending**. The IBM i ILE RPG compiler, the official toolchain, has not run this sample. Since 2026-12-17 the corpus counts only a language's official or reference toolchain as verification. The JaRIKo 1.5.0 run recorded below used an independent, unofficial implementation, so it is kept as reference evidence and is not counted (reopened on 2026-12-18).

## Reference run on November 19, 2026 (unofficial, not counted)

The compatible RPGLE interpreter loaded the complete source. Its DSPLY sink emitted the exact greeting.

Run `java -cp <JaRIKo dependencies> RunRpg.java <source directory>`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave800_main.json).

[Prior attempt](verification/native_20261119_wave800_prior_attempt.json).

<details>
<summary>Earlier instructions and evidence</summary>

Fill in RPGLE free-format and view your greeting with DSPLY.

Canonical type `programming`, language_id `609977990`.

Suggested toolchain: IBM i ILE RPG compiler.

From the example directory:

```sh
CRTBNDRPG PGM(TEST/HELLO) SRCSTMF(hello.rpgle)
CALL PGM(TEST/HELLO)
```

Expected result: DSPLY Hello, World! message.

Bookcase and path names must be adapted to a IBM test.

Stato iniziale: creato; sintassi e semantica in attesa. IBM i e ILE RPG compiler non disponibili.

Sources:

- [IBM RPG free form](https://www.ibm.com/docs/en/i/7.5.0?topic=specifications-fully-free-form-statements)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.rpgle` | [hello.rpgle](hello.rpgle) created; verification pending (unofficial reference run only) |
| `.sqlrpgle` | [hello.sqlrpgle](variants/sqlrpgle-34018e4d/hello.sqlrpgle) created; verification pending |

</details>
