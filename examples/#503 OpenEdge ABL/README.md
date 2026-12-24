# #503 OpenEdge ABL

## Verification status

Syntax: **verified** on December 22, 2026 with Progress's CABL proparse 3.11.1. Behavior: **pending**: Progress OpenEdge, the official toolchain, has not run this sample. The corpus counts only a language's official or reference toolchain as verification. The Golden Code FWD 4.0.0 converter run recorded below used an independent, unofficial implementation, so it is kept as reference evidence and is not counted.

## Syntax check on December 22, 2026

The parser accepted the unchanged file (11 tokens). It rejected a copy with the statement cut short and a copy with MESSAGE misspelled.

This is the parser Progress publishes for its code analysis plugin, not the OpenEdge compiler. The program was not run.

[Source of the parser](https://github.com/progress/sonar-openedge). [Commands, output and SHA-256](verification/native_20261222_proparse.json).

![Saved output of the OpenEdge ABL parser check](verification/native_20261222_proparse.png)

## Reference run on November 19, 2026 (unofficial, not counted)

FWD converted the unchanged ABL program. The generated source and compiled JVM instructions bind the exact greeting to the informational message operation with its OK button. The check inspects compiled behavior and opens no dialog.

Run `ant ant-compile && ant convert.list, then compile Hello.java and inspect corpus.greeting.Hello with javap -c -p`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave800_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Show the greeting in an ABL information window.

Canonical type `programming`, language_id `264`.

Suggested toolchain: Progress OpenEdge ABL.

From the example directory:

```sh
pro -p hello.p
```

Expected result: alert box with Hello, World!.

It requires the OpenEdge runtime; it is not interpreted as another Pascal.

Initial state (superseded, see the top): created; syntax and behavioral verification pending. Runtime Progress OpenEdge unavailable.

Sources:

- [Progress MESSAGE](https://docs.progress.com/bundle/abl-reference/page/MESSAGE-statement.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.p` | [hello.p](hello.p), [driver.p](variants/cls-699ea095/driver.p) created; `hello.p` syntax verified, `driver.p` not checked; behavior pending |
| `.cls` | [CorpusGreeting.cls](variants/cls-699ea095/CorpusGreeting.cls) created; verification pending |
| `.w` | [hello.w](variants/w-931a997c/hello.w) created; verification pending |

</details>
