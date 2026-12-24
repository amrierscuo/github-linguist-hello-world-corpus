# #512 OverpassQL

## Verified on November 18, 2026

The native Overpass interpreter executed the original program against isolated synthetic data. The derived element has the required greeting tag.

Run `osm3s_query --db-dir=<isolated test database> < hello.overpassql`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Produce a derived Overpass element with a tag equal to the greeting.

Canonical type `programming`, language_id `689079655`.

Suggested toolchain: Overpass API query engine.

From the example directory:

```sh
Run the file with a local Overpass engine or Overpass Turbo.
```

Expected result: JSON with derived element greeting and message tag Hello, World!.

make creates a local element and does not require a geographical query; the engine remains necessary.

Initial state: created; syntax and semantics pending. Local Overpass engine not available.

Sources:

- [Overpass QL make](https://wiki.openstreetmap.org/wiki/Overpass_API/Overpass_QL#The_statement_make)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.overpassql` | [hello.overpassql](hello.overpassql) Syntax and behavior verified |

</details>
