# #348 Jupyter Notebook

Canonical entry `Jupyter Notebook`, type `markup`, language_id `185`.

Validate an original notebook and start its real Python kernel to compute and print the greeting.

## Toolchain and reproduction

Official nbformat, nbclient and genuine Jupyter Python kernel, nbformat 5.10.4; nbclient 0.10.2; ipykernel 7.1.0. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

nbformat 5.10.4, nbclient 0.10.2 and ipykernel 7.1.0 already present. Requires the local python3 kernelspec. The initial notebook has empty outputs; the completed copy remains in build.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
python verify.py hello.ipynb build
```

Expected result: Valid notebook; cell executed once; stdout Hello, World!; PASS.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The authentic validator checks the structure before and after execution. The kernel runs the original cell and the check compares execution_count and the stdout stream; the log records the hash of the produced notebook. A Windows ZMQ warning about the selector thread does not prevent execution.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://nbformat.readthedocs.io/en/latest/](https://nbformat.readthedocs.io/en/latest/)
- [https://nbclient.readthedocs.io/en/latest/client.html](https://nbclient.readthedocs.io/en/latest/client.html)
- [https://jupyter.org/](https://jupyter.org/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.ipynb` | [hello.ipynb](hello.ipynb) verified |
