# #111 CartoCSS

## Verification status

Syntax and behavior: **verified** on December 25, 2026 with carto 1.2.0 and Mapnik 3.1.0.

## Official run on December 25, 2026

carto is the original CartoCSS compiler, by Mapbox. It turned the style and its small project file into a map file for Mapnik, the program that CartoCSS was made for. Mapnik drew the label, and Tesseract read it in the picture:

```text
$ carto project.mml > map.xml
$ mapnik-render --xml map.xml --img hello.png --scale-factor 4
$ tesseract hello.png -
Hello, World!
```

Mapnik refused the former version of the label: Failed to parse expression. carto refused a copy with a misspelled property: Unrecognized rule: text-nome. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51847328682/job/160291895938) and [commands, output and SHA-256](verification/native_20261225_official.json).

Limits:

- The sample was corrected on this day. Mapnik reads a label as an expression, so the text needs quotes of its own. Without them, no map could be drawn.
- `project.mml` is new. It gives the style a map with one point, where the label goes.
- The picture is drawn four times larger than normal, with the DejaVu Sans font.

![Hello, World! in dark letters on a white map, drawn by Mapnik](verification/native_20261225_official.png)

Complete map that Mapnik 3.1.0 drew from the style of the sample, after the carto 1.2.0 compiler had turned it into a map file. It is drawn four times larger than normal.

The image contains only this project's text, drawn with the DejaVu Sans font. carto is distributed under the Apache License 2.0, and Mapnik under the GNU LGPL 2.1. The image is excluded from the project's MIT License.

## Earlier run on October 8, 2026 (not counted)

The same compiler translated the former version of the style on Windows, and a script, `verify.cjs`, looked for the text in the result. No map was drawn, so the script did not see the mistake. It is no longer in this folder. [Evidence](verification/verification.log).

<details>
<summary>Earlier instructions and evidence</summary>

Compile a CartoCSS style into a Mapnik TextSymbolizer containing the label Hello, World!.

Canonical type: `programming`; `language_id`: `53`.

Suggested toolchain: Node.js 22 and carto 1.2.0. The version actually tried, when available, is in the log.

From the example folder, depending on the PATH:

```sh
node verify.cjs
```

Expected result: Mapnik XML accepted by the CartoCSS compiler with TextSymbolizer, expected greeting and font.

The check concerns the translation of the style into XML and the presence of the text; rendering a map and the actual availability of the font in Mapnik are additional verifications.

Recorded status: syntax verified; behavior verified. Tried toolchain: Node.js 22.20.0 + carto 1.2.0. See [log](verification/verification.log).

Primary sources or original references of the project:

- [CartoCSS — original implementation](https://github.com/mapbox/carto)
- [CARTO — text properties](https://cartodb.github.io/developers/styling/cartocss/)

Reproducible dependencies in a dedicated work folder:

```sh
npm install --ignore-scripts --no-audit --no-fund carto@1.2.0
```

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.mss` | [hello.mss](hello.mss) verified |
