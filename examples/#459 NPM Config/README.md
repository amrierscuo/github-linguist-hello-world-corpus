# #459 NPM Config

Canonical entry `NPM Config`, type `data`, language_id `685022663`.

Read the value Hello, World! from the project's local NPM configuration.

## Toolchain and reproduction

Actual NPM project npmrc parser/config reader, 11.14.1. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Real NPM 11.14.1. Copy .npmrc into a temporary project with a private package.json and use two empty config files to isolate the project.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
npm --userconfig /path/to/empty-user.npmrc --globalconfig /path/to/empty-global.npmrc config get init-author-name
```

Expected result: Hello, World!

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The NPM parser/config reader read init-author-name and audit=false. No package installed, no modification to user/global configurations.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://docs.npmjs.com/cli/v11/configuring-npm/npmrc](https://docs.npmjs.com/cli/v11/configuring-npm/npmrc)
- [https://docs.npmjs.com/cli/v11/using-npm/config#init-author-name](https://docs.npmjs.com/cli/v11/using-npm/config#init-author-name)
