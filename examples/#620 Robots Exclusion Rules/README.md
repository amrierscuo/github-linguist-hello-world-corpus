# #620 Robots Exclusion Rules

Canonical entry `Robots Exclusion Rules`, type `data`, language_id `674736065`.

Verify a robots.txt policy that allows the greeting file and blocks a private path.

## Toolchain and reproduction

Python standard-library urllib.robotparser policy engine, 3.13.9. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

urllib.robotparser from the Python standard library; original file and local target.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
python verify.py
```

Expected result: Hello, World! in the output or in the conforming data, according to the described scope.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The real parser allows /hello.txt and rejects /private/file for CorpusBot. The target contains the greeting; no network access and no hosting.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://www.rfc-editor.org/rfc/rfc9309](https://www.rfc-editor.org/rfc/rfc9309)
