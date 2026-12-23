# #321 JASS

## Verification status

Syntax and behavior: **pending**. Warcraft III, the official toolchain, has not run this sample. Since 2026-12-17 the corpus counts only a language's official or reference toolchain as verification. The WurstScript 2.1.0 with an emulated debug callback run recorded below used an independent, unofficial implementation, so it is kept as reference evidence and is not counted (reopened on 2026-12-18).

## Reference run on November 18, 2026 (unofficial, not counted)

The Wurst JASS parser accepted the exact original source. A fixture passed the parsed call into the compatible execution AST and emulated the game debug callback. Invoking the original entry point produced the greeting.

Run `javac JassCheck.java; java -cp <WurstScript jar>:. JassCheck`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Show Hello, World! to players of a map Warcraft III via BJDebugMsg.

Canonical type `programming`, language_id `504860504`.

Suggested toolchain: pjass for control; Warcraft III with common.j and Blizzard.j to perform.

From the example directory:

```sh
pjass common.j Blizzard.j hello.j
```

Expected result: accepted script; Hello, World! message visible in the test map.

common.j and Blizzard.j belong to the game toolchain and are not invented or redistributed here. The semantics require the map and the Warcraft III runtime.

Initial status: created; syntax and semantics pending. Game JASS libraries and map runtime not available.

Sources:

- [pjass — original compiler](https://github.com/lep/pjass)
- [GitHub Linguist — JASS examples](https://github.com/github-linguist/linguist/tree/main/samples/JASS)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.j` | [hello.j](hello.j) created; verification pending (unofficial reference run only) |

</details>
