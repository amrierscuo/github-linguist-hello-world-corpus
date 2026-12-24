# #446 MoonBit

Canonical entry `MoonBit`, type `programming`, language_id `181453007`.

Compile an original MoonBit project and print the greeting in the JavaScript target.

## Toolchain and reproduction

Official MoonBit compiler/build tool and core standard library, moon 0.1.20260920 ( 914d7da 2026-09-20 );; Feature flags enabled: rr_moon_mod,rr_moon_pkg. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Official MoonBit and core standard library: Windows portable distribution, local MOON_HOME. The preparation of the core uses moon bundle --target js --all from the directory lib/core.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
moon run --target js cmd/main
```

Expected result: Hello, World!

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The genuine compiler and build tool accept the project and the JS target produces the exact text. The old JSON configuration is still accepted with a deprecation notice.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://www.moonbitlang.com/download](https://www.moonbitlang.com/download)
- [https://docs.moonbitlang.com/en/latest/tutorial/index.html](https://docs.moonbitlang.com/en/latest/tutorial/index.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.mbt` | [main.mbt](cmd/main/main.mbt) verified |
