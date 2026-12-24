# #226 GCC Machine Description

## Verified on November 18, 2026

The genuine GCC machine-description generator read the original definition and emitted thirteen C constants. The emitted bytes decode to the exact greeting.

Run `build/genconstants hello.md`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Entry and canonical order of the corpus's `reference/languages.yml`. Sources and fixtures are original.

## Goal

Define 13 GCC Machine Description constants that encode the Hello, World! bytes.

The file uses the documented MD construct called define_constants, without inventing instruction patterns for a CPU. The greeting is contained in the values of the constants. genconstants is an internal tool of the GCC build; an installed gcc compiler is not equivalent to the MD parser.

## Toolchain and reproduction

Internal genconstants generator of a GCC build tree; actual version to be recorded

Commands in the example folder with the tools available in PATH. Use a temporary copy for build and output; test dependencies are isolated in work.

```text
genconstants hello.md > greeting-constants.h
```

```text
Check CORPUS_CHAR_00..12 in the generated header.
```

## Expected result and status

The 13 emitted macros have the ASCII values 72,101,108,108,111,44,32,87,111,114,108,100,33.

Artifact created: yes. syntax verified: no. behavior verified: no.

Documented source; no native parser/compiler/runtime was run for this item.

Blockers: A GCC build tree with the genconstants generator is not available; the MD file has not been analyzed by the original generator.

## Primary sources

- https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gccint/Machine-Desc.html
- https://gcc.gnu.org/onlinedocs/gcc-7.3.0/gccint/Constant-Definitions.html

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.md` | [hello.md](hello.md) Syntax and behavior verified |

</details>
