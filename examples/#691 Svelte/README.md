# #691 Svelte

Canonical entry `Svelte`, type `markup`, language_id `928734530`.

Compile and render a Svelte5 component with a name parameter.

## Toolchain and reproduction

Official svelte compiler/parser and server renderer, 5.57.2. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Original Svelte compiler and server renderer, precise version in the log.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
npm install --prefix .tools svelte; node verify.cjs .tools build
```

Expected result: Hello, World! in the conforming result, according to the described scope.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The compiler emits real ESM and server.render produces correct World and Reader. The goal is SSR; the browser is not needed.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://svelte.dev/docs/svelte/svelte-server](https://svelte.dev/docs/svelte/svelte-server)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.svelte` | [Greeting.svelte](Greeting.svelte) verified |
