# #701 TSPLIB data

Canonical entry and order from reference/languages.yml. The source and fixtures are original.

## Goal

Parse an original TSP problem and read the metadata Hello, World!.

Three cities, EUC_2D distances and COMMENT containing the greeting. The driver uses the authentic parser, checks the nodes and one distance, then reads COMMENT; it does not solve a TSP.

## Toolchain and reproduction

Original tsplib95 0.7.1

Commands from the example folder; use tools installed in PATH and a temporary copy for build/output. The test dependencies are isolated in work.

```text
python verify.py
```

## Expected result and status

COMMENT = Hello, World!, three nodes and distance1 between nodes1 and2.

Artifact created: yes. syntax verified: yes. behavior verified: yes.

The verification/toolchain.json log records SHA-256 of the sources, provenance and versions, actual commands, exit/stdout/stderr and test scope.

## Primary sources

- https://tsplib95.readthedocs.io/en/stable/pages/usage.html

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.tsp` | [hello.tsp](hello.tsp) verified |
