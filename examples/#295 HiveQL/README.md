# #295 HiveQL

## Verified on November 18, 2026

The official Apache Hive SQL driver evaluated the original SELECT against a private local session and returned the exact scalar row.

Run `java -cp <recorded Maven dependencies> RunHive.java`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

[Earlier evidence](verification/toolchain.json).

<details>
<summary>Earlier instructions and evidence</summary>

Voice and canonical order of the `reference/languages.yml` of the corpus.Sources and fixtures are original.

## Goal

Analyze HiveQL and, with a Hive engine, return the greeting column = Hello, World!.

The original SQLGlot parser is invoked with read=hive and regenerates the query in the same dialect. This checks HiveQL parsing; the Apache Hive execution of the concat function was not performed. A SQLite result is not treated as equivalent to Hive semantics.

## Toolchain and reproduction

SQLGlot30.21.0 Hive parser; Apache Hive for runtime queries not set up

Commands in the example folder with the tools available in PATH. Use a temporary copy for build and output; test dependencies are isolated in work.

```text
python check.py
```

```text
Con Hive disponibile: hive -f hello.hql
```

## Expected result and status

Query accepted, a greeting line with Hello, World! value.

Artifact created: yes. syntax verified: yes. behavior verified: no.

The `verification/toolchain.json` log records provenance and versions, SHA-256 of sources, actual commands, exit/stdout/stderr and test scope.

Blockers: Apache Hive and its query runtime not set up; semantics pending.

## Primary sources

- https://cwiki.apache.org/confluence/spaces/Hive/pages/27362046/LanguageManual+UDF
- https://github.com/tobymao/sqlglot

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.q` | [hello.q](variants/q-b10f5c88/hello.q) created; verification pending |
| `.hql` | [hello.hql](hello.hql), [hello.hql](variants/q-b10f5c88/hello.hql) created; verification pending |

</details>
