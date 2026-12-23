# #149 Cypher

The canonical entry and order come from the corpus's `reference/languages.yml`. Sources and fixtures are original; any dumps or bundles come from the stated tools.

## Goal

Run a Cypher query that returns a single greeting line = Hello, World!.

The query uses RETURN, string concatenation and an alias. verify.py opens a temporary local database in the working copy, runs hello.cypher with the Kuzu engine and checks columns and rows. The verification concerns the Cypher dialect implemented by Kuzu; it does not require a Neo4j server or external connections.

## Toolchain and reproduction

Kuzu 0.11.3, original Cypher engine via Python 3.13.9

Commands in the example folder with the toolchain available in PATH. Use a temporary copy: databases, objects, audio and other test outputs do not belong to the corpus.

```text
python verify.py
```

## Expected result and status

PASS: one row, greeting = Hello, World!; exit 0.

Artifact created: yes. syntax verified: yes. behavior verified: yes.

The `verification/toolchain.json` log records versions and provenance, SHA-256 of the source, actual commands, exit, stdout and stderr normalized.

## Primary sources

- https://neo4j.com/docs/cypher-manual/4.4/clauses/return/
- https://kuzudb.github.io/docs/client-apis/python/
- https://github.com/kuzudb/kuzu

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.cyp` | [hello.cyp](variants/ext-cyp-2e637970/hello.cyp) created; verification pending |
| `.cypher` | [hello.cypher](hello.cypher) verified |
