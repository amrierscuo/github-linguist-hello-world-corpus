# #357 KiCad Layout

## Verified on November 18, 2026

The official KiCad CLI loaded the original source and used its headless plotter to generate an SVG containing the greeting and rendered vector paths.

Run `kicad-cli pcb export svg --layers F.Silkscreen,Edge.Cuts -o rendered.svg hello.kicad_pcb`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `KiCad Layout`, type `data`, language_id `187`.

Describe a KiCad board with a rectangular edge and Hello, World! text on the front silkscreen.

## Toolchain and reproduction

Required genuine toolchain not available/configured, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Native .kicad_pcb format, version 20221018, compatible with KiCad 7. The file contains two copper layers, silkscreen and Edge.Cuts; no component or routing is necessary for the goal.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
kicad-cli pcb export svg --layers F.Silkscreen,Edge.Cuts --output build/ hello.kicad_pcb; open the board in PCB Editor and check text and edge
```

Expected result: KiCad loads the board and the SVG shows a rectangular outline and Hello, World!.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

The description is original and follows the format documentation; the CAD toolchain is not available and is not replaced by a generic S-expression parser.

Remaining requirements:

- Native KiCad PCB loader/exporter is not available.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://dev-docs.kicad.org/en/file-formats/sexpr-pcb/](https://dev-docs.kicad.org/en/file-formats/sexpr-pcb/)
- [https://docs.kicad.org/7.0/en/pcbnew/pcbnew.html](https://docs.kicad.org/7.0/en/pcbnew/pcbnew.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.kicad_pcb` | [hello.kicad_pcb](hello.kicad_pcb) Syntax and behavior verified |
| `.kicad_mod` | [hello.kicad_mod](variants/kicad-mod-72f4d4f5/hello.kicad_mod) created; verification pending |
| `.kicad_wks` | [hello.kicad_wks](variants/kicad-wks-ff39775a/hello.kicad_wks) created; verification pending |

</details>
