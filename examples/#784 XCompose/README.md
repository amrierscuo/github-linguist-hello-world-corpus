# #784 XCompose

## Verification status

Syntax and behavior: **verified** on December 24, 2026 with libX11 1.8.7.

## Official run on December 24, 2026

libX11 is the library that XCompose files are written for. The small program [compose.c](../../tools/official/compose.c) gave it the keys Compose, h and w on a virtual X server, with the unchanged file as its table:

```text
$ XCOMPOSEFILE=XCompose ./compose Multi_key h w
composed: Hello, World!
```

With a copy without the colon, the same keys gave no text. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726783156) and [commands, output and SHA-256](verification/native_20261224_official.json).

Limit:

- The key presses came from the test program, not from a keyboard.

## Reference run on October 8, 2026 (unofficial, not counted)

libxkbcommon 1.6.0, an independent library, composed the same text. [Evidence](verification/toolchain.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry and order from reference/languages.yml. The source and fixtures are original.

## Goal

Parse XCompose and produce Hello, World! from the sequence Multi_key,h,w.

The native XCompose parser reads a buffer fixture and the state machine receives three keysyms. No X server, physical keyboard or system configuration file is changed.

## Toolchain and reproduction

Original Libxkbcommon1.6.0, Python ctypes

Commands from the example folder; use tools installed in PATH and a temporary copy for build/output. The test dependencies are isolated in work.

```text
python3 verify.py /path/to/libxkbcommon.so.0
```

## Expected result and status

COMPOSED state and UTF8 string Hello, World!.

Artifact created: yes. syntax verified: yes. behavior verified: yes.

The verification/toolchain.json log records SHA-256 of the sources, provenance and versions, actual commands, exit/stdout/stderr and test scope.

## Primary sources

- https://xkbcommon.org/doc/current/group__compose.html

</details>
