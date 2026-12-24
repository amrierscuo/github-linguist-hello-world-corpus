# #180 Eagle

## Verified on December 21, 2026 with CadSoft EAGLE 7.7.0

EAGLE opened the unchanged `hello.sch` and reported one text, `Hello, World!`, on layer 97 (Info). It then exported the drawing below. A copy with another text showed that text, and a truncated copy was rejected. [Evidence](verification/native_20261221_eagle770.json) and [public run](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/50786822039).

![Drawing exported by EAGLE](verification/native_20261221_eagle770.png)

The run used EAGLE Express, the free license for non-commercial use and evaluation. The vendor has withdrawn EAGLE 7.7.0, so the installer came from the Internet Archive's copy of CadSoft's own download; its SHA-256 matches the one [published independently](https://woody.us.es/~chavez/eagle-7.7/SHA256SUMS). Syntax was already verified with the vendor EAGLE 7.7.0 DTD ([evidence](verification/result.json)).

## Earlier run on November 19, 2026 (eagle-viewer 1.0.0, unofficial, superseded)

The compatible Eagle viewer parsed the untouched schematic and its native vector renderer exported the Info-layer text geometry as SVG. The rendered SVG text contains the exact greeting.

Run `eagle-viewer --sch hello.sch --json-only --no-open > design.json && python3 export_schematic.py <viewer source>`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave756_main.json).

[Earlier evidence](verification/result.json).

<details>
<summary>Earlier instructions and evidence</summary>

Open a minimal original EAGLE schematic with Hello, World! text on the Info layer 97.

## Toolchain

Python 3.13.9; lxml 6.0.2; original EAGLE 7.7.0 vendor DTD mirrored in drtrigon/eagle

## Commands and procedure

python -m pip install -r requirements.txt; python verify.py / percorso/eagle.dtd; open hello.sch in EAGLE/Fusion Electronics

## Expected result

DTD validates the schematic; in CAD the text appears on the Info layer.

## Status

syntax and behavior verified on 2026-12-21 (see the top of this page).

The schematic is an EAGLE XML artifact with drawing/settings/grid/layers/schematic/sheets/plain/text, without invented circuits or components. The vendor's original DTD is retrieved from a third-party mirror and is kept only in work with its hash in the log. The checker uses that complete DTD, not a custom validation.

Actual verification of 2026-10-08T12:01:47.817528+00:00 on Windows x64: [log](verification/result.json).
Hashes of sources/checker, actual versions and commands, exit codes, stdout/stderr and test limits are in the log.

## Primary sources and format reference

- [https://help.autodesk.com/cloudhelp/ENU/Fusion-ECAD/files/ECD-ULP-OBJECT-TYPES.htm](https://help.autodesk.com/cloudhelp/ENU/Fusion-ECAD/files/ECD-ULP-OBJECT-TYPES.htm)
- [https://github.com/github-linguist/linguist/blob/main/samples/Eagle/Eagle.sch](https://github.com/github-linguist/linguist/blob/main/samples/Eagle/Eagle.sch)
- [https://github.com/drtrigon/eagle/blob/master/doc/eagle.dtd](https://github.com/drtrigon/eagle/blob/master/doc/eagle.dtd)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.sch` | [hello.sch](hello.sch) syntax and behavior verified |
| `.brd` | [hello.brd](variants/ext-brd-2e627264/hello.brd) created; verification pending |

</details>
