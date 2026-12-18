# #180 Eagle

## Verification status

Syntax: **verified** with the vendor EAGLE 7.7.0 DTD ([evidence](verification/result.json)). Behavior: **pending**: Autodesk EAGLE, the official toolchain, has not run this sample. Since 2026-12-17 the corpus counts only a language's official or reference toolchain as verification. The eagle-viewer 1.0.0 run recorded below used an independent, unofficial implementation, so it is kept as reference evidence and is not counted (reopened on 2026-12-18).

## Reference run on November 19, 2026 (unofficial, not counted)

The compatible Eagle viewer parsed the untouched schematic and its native vector renderer exported the Info-layer text geometry as SVG. The rendered SVG text contains the exact greeting.

Run `eagle-viewer --sch hello.sch --json-only --no-open > design.json && python3 export_schematic.py <viewer source>`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave756_main.json).

[Earlier evidence](verification/result.json).

<details>
<summary>Earlier instructions and evidence</summary>

Open a schematic EAGLE minimum original with Hello, World! text on the Info 97. layer

## Toolchain

Python 3.13.9; lxml 6.0.2; original EAGLE 7.7.0 vendor DTD mirrored in drtrigon/eagle

## Commands and procedure

python -m pip install -r requirements.txt; python verify.py / percorso/eagle.dtd; open hello.sch in EAGLE/Fusion Electronics

## Expected result

DTD validates the schematic; in CAD the text appears on the Info layer.

## Status

syntax verified; behavioral verification pending.

Lo schematico è un artefatto XML EAGLE con drawing/settings/grid/layers/schematic/sheets/plain/text, senza circuiti o componenti inventati. Il DTD originale del vendor è reperito in un mirror terzo ed è conservato solo in work con hash nel log. Il checker usa quel DTD completo, non una validazione personalizzata. L’apertura e la resa nella CAD restano da provare.

Actual verification of 2026-10-08T12:01:47.817528+00:00 on Windows x64: [log](verification/result.json).
Hash of sorgenti/checker, real versions and commands, output codes, stdout/stderr and test limits are in the log.

Remaining requirements:
- Autodesk EAGLE/Fusion Electronics CAD opening and visual text check not performed.

## Primary sources and format reference

- [https://help.autodesk.com/cloudhelp/ENU/Fusion-ECAD/files/ECD-ULP-OBJECT-TYPES.htm](https://help.autodesk.com/cloudhelp/ENU/Fusion-ECAD/files/ECD-ULP-OBJECT-TYPES.htm)
- [https://github.com/github-linguist/linguist/blob/main/samples/Eagle/Eagle.sch](https://github.com/github-linguist/linguist/blob/main/samples/Eagle/Eagle.sch)
- [https://github.com/drtrigon/eagle/blob/master/doc/eagle.dtd](https://github.com/drtrigon/eagle/blob/master/doc/eagle.dtd)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.sch` | [hello.sch](hello.sch) syntax verified; behavior pending (unofficial reference run only) |
| `.brd` | [hello.brd](variants/ext-brd-2e627264/hello.brd) created; verification pending |

</details>
