# #269 Graph Modeling Language

Canonical entry `Graph Modeling Language`, type `data`, language_id `138`.

Represent a GML directed graph with a node labeled with the greeting.

## Toolchain and reproduction

NetworkX native GML reader, 3.5. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

NetworkX 3.5 on Python 3.13.9. read_gml(label=None) retains the numerical id and reads label as an attribute.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
python -m pip install networkx==3.5; python verify.py hello.gml
```

Expected result: Hello, World! and PASS of the graph fields.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The existing reader analyzes the format and the check verifies only one 0 node, directed graph, zero edges and exact label. No homemade GML parser is used.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://networkx.org/documentation/stable/reference/readwrite/generated/networkx.readwrite.gml.read_gml.html](https://networkx.org/documentation/stable/reference/readwrite/generated/networkx.readwrite.gml.read_gml.html)
- [https://github.com/networkx/networkx](https://github.com/networkx/networkx)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.gml` | [hello.gml](hello.gml) verified |
