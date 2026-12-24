# #776 Wollok

Canonical entry `Wollok`, type `programming`, language_id `632745969`.

Original Wollok object greeting with a hello() method, imported by a program that sends the result to console.println.

## Toolchain and reproduction

wollok-ts / Node.js 22.20.0, 4.3.0. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Node.js 22.20.0 and wollok-ts 4.3.0 of the Uqbar project. Install the package in an external prefix and set NODE_PATH to its node_modules.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
node verify.cjs
```

Expected result: Hello, World! produced by the program and PASS.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The original parser analyzes both sources, buildEnvironment links them with WRE and the original interpreter runs the program.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://uqbar-project.github.io/wollok-ts/](https://uqbar-project.github.io/wollok-ts/)
- [https://github.com/uqbar-project/wollok-ts](https://github.com/uqbar-project/wollok-ts)
- [https://www.wollok.org/](https://www.wollok.org/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.wlk` | [greeting.wlk](greeting.wlk) verified |
