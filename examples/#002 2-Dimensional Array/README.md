# #002 2-Dimensional Array

## Verified on December 20, 2026 with the Neverwinter Nights server

The official Neverwinter Nights: Enhanced Edition dedicated server loaded the unchanged table. A script read both cells with `Get2DAString` and the server log showed `2DA: [Hello, World!]`. The header changed that day from `2DA V1.0` to `2DA V2.0`, because the server returned empty cells for V1.0; the cells are the same. [Evidence](verification/native_20261220_nwnserver.json) and [public run](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/50629646388).

## Earlier run on November 18, 2026 (GemRB, unofficial, V1.0 header, superseded)

GemRB's open-source Infinity Engine importer loaded the exact V1.0 file. The actual table exposed the two intended columns, and the values combined to the full greeting.

Run `g++ check.cpp <2DAImporter.cpp> <libgemrb_core.so> -o check; ./check`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

`hello.2da` is a **2DA V2.0** table, the variant used by the Aurora Engine of Neverwinter Nights.
`0` line contains `Hello,` in `GREETING` column and `World!` in column
`TARGET`. It is an example of data, so it does not print a message independently.
Reading the two values and separating them with a space you get `Hello, World!`.

The header identifies the format. The second line is blank, because this table sets no default
value. The greeting uses two cells, one for each word.

## Toolchain and reproducible verification

The earlier GemRB check used its native 2DA importer of **GemRB**, via
its Python console, with the file available between the resources of the game as
`hello.2da`:

```python
import GemRB
from GUIDefines import GTV_STR
t = GemRB.LoadTable("hello")
greeting = t.GetValue(0, 0, GTV_STR) + " " + t.GetValue(0, 1, GTV_STR)
assert greeting == "Hello, World!"
```

There is no step in compiling the data file. Import must succeed,
with a row and two columns, and the arrangement must pass.
with risorse/configurazione game. The file does not replace tables of the game:
has a dedicated name.

## Status and limitations

Syntax and behavior verified with the Neverwinter Nights server; see the section at the top.

## Primary sources

- [IESDP, specifica di 2DA V1.0](https://gibberlings3.github.io/iesdp/file_formats/ie_formats/2da.htm).
- [GemRB, implementazione dell'importatore 2DA](https://github.com/gemrb/gemrb/blob/master/gemrb/plugins/2DAImporter/2DAImporter.cpp).
- [GemRB, caricamento dei dati tabellari](https://gemrb.org/GUIScript/functions/LoadTable.html).
- [GemRB, lettura delle celle e tipo `GTV_STR`](https://gemrb.org/GUIScript/functions/Table_GetValue.html).

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.2da` | [hello.2da](hello.2da) syntax and behavior verified |

</details>
