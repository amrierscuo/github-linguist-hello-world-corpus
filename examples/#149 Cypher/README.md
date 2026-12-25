# #149 Cypher

## Verification status

Syntax and behavior: **verified** on December 24, 2026 with Neo4j Community Edition 5.26.35.

## Official run on December 24, 2026

Neo4j created Cypher and makes this database and its command-line client. The unchanged file ran in Neo4j's official container image:

```text
$ cypher-shell --format plain < hello.cypher
greeting
"Hello, World!"
```

A copy without its second string was refused: Invalid input 'greeting'. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726783156) and [commands, output and SHA-256](verification/native_20261224_official.json).

Limit:

- The query reads no stored data.

## Reference run on October 8, 2026 (unofficial, not counted)

Kuzu 0.11.3, an independent database that also reads Cypher, returned the same row. [Evidence](verification/toolchain.json).

<details>
<summary>Earlier instructions and evidence</summary>

The canonical entry and order come from the corpus's `reference/languages.yml`. Sources and fixtures are original; any dumps or bundles come from the stated tools.

## Goal

Run a Cypher query that returns a single row greeting = Hello, World!.

The query uses RETURN, string concatenation and an alias. verify.py opens a temporary local database in the working copy, runs hello.cypher with the Kuzu engine and checks columns and rows. The verification concerns the Cypher dialect implemented by Kuzu; it does not require a Neo4j server or external connections.

## Toolchain and reproduction

Kuzu 0.11.3, an independent Cypher engine, via Python 3.13.9

Commands in the example folder with the toolchain available in PATH. Use a temporary copy: databases, objects, audio and other test outputs do not belong in the corpus.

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

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.cyp` | [hello.cyp](variants/ext-cyp-2e637970/hello.cyp) created; verification pending |
| `.cypher` | [hello.cypher](hello.cypher) verified |
