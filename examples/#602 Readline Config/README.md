# #602 Readline Config

Canonical entry `Readline Config`, type `data`, language_id `538732839`.

Decode an inputrc that binds an escape sequence to the greeting text.

## Toolchain and reproduction

Authentic GNU Bash Readline inputrc reader/bind macro listing — GNU bash, version 5.2.21(1)-release (x86_64-pc-linux-gnu). Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Bash 5.2.21 with GNU Readline; the file contains original editing-mode and macro keybinding.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
bash --noprofile --norc -c 'bind -f "$1"; bind -S' bash .inputrc
```

Expected result: Hello, World! in the output or in the conforming data, according to the described scope.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

Parsing and lookup of the real macro: bind -S shows the Hello, World! value. The verified scope is the reading of the configuration; physically pressing the key is not tested.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://www.gnu.org/software/bash/manual/html_node/Readline-Init-File.html](https://www.gnu.org/software/bash/manual/html_node/Readline-Init-File.html)
