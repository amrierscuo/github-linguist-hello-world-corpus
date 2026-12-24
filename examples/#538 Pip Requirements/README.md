# #538 Pip Requirements

Canonical entry `Pip Requirements`, type `data`, language_id `684385621`.

Resolve a Pip requirements list for an original local package that returns the greeting.

## Toolchain and reproduction

Actual pip requirements reader/local package resolver and Python, pip 26.1 from <user-home>\ AppData\Roaming\Python\Python313\site-packages\pip (python 3.13 ). Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Pip 26.1 and Python 3.13.9 with setuptools. The test copies requirements and project into work, installs only in the temporary folder and does not use the network.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
python -m pip install --no-index --no-deps --no-build-isolation --target build/installed -r requirements.txt; PYTHONPATH=build/installed python -m corpus_greeting
```

Expected result: The conforming result contains Hello, World!, according to the described scope.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The real parser/resolver of Pip reads the local requirement, builds/installs the original package and the installed module prints the greeting.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://pip.pypa.io/en/stable/reference/requirements-file-format/](https://pip.pypa.io/en/stable/reference/requirements-file-format/)
