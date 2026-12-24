# #778 Wren

Canonical entry `Wren`, type `programming`, language_id `713580619`.

Original Wren program that interpolates the name World and writes the greeting with System.print.

## Toolchain and reproduction

Original Wren 0.4.0 C VM / GCC, gcc (Ubuntu 13.3.0-6ubuntu2 ~ 24.04.1 ) 13.3.0. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Official Wren 0.4.0 sources from the tagged release; GCC 13.3.0. WREN and output are directories external to the example. host.c is a small original host for the Wren C API; the whole VM and the parser come from the original project.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
Linux: gcc -std=c99 -I<WREN>/src/include -I<WREN>/src/vm -I<WREN>/src/optional host.c <WREN>/src/vm/*.c <WREN>/src/optional/*.c -lm -o <output>/wrenhost
<output>/wrenhost hello.wren
```

Expected result: Hello, World! followed by a newline; exit code 0.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

Compilation of the official VM with the original optional modules, then wrenInterpret on the .wren source. The return code WREN_RESULT_SUCCESS and stdout are verified. No ad hoc interpreter is used.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://wren.io/embedding/](https://wren.io/embedding/)
- [https://wren.io/interpolation.html](https://wren.io/interpolation.html)
- [https://github.com/wren-lang/wren/releases/tag/0.4.0](https://github.com/wren-lang/wren/releases/tag/0.4.0)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.wren` | [hello.wren](hello.wren) verified |
