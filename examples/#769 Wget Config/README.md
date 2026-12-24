# #769 Wget Config

Canonical entry `Wget Config`, type `data`, language_id `668457123`.

Original GNU Wget configuration that sets User-Agent to `Hello, World!`, with limited timeout and number of attempts; a local resource returns the same greeting.

## Toolchain and reproduction

GNU Wget, GNU Wget 1.21.4 built on linux-gnu.. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Linux: GNU Wget 1.21.4 and Python 3.12; start the command in the example directory. The driver sets WGETRC to the local .wgetrc, opens a temporary loopback port and closes the server at the end of the test.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
python3 verify.py
```

Expected result: Response Hello, World!, observed User-Agent Hello, World! and PASS.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The real wget command reads the config and sends the HTTP request. The server observes the User-Agent value, while the driver also checks the received body. No request to an external host is required.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://www.gnu.org/software/wget/manual/html_node/Wgetrc-Commands.html](https://www.gnu.org/software/wget/manual/html_node/Wgetrc-Commands.html)
