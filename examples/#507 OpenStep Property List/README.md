# #507 OpenStep Property List

## Verification status

Syntax and behavior: **verified** on December 24, 2026 with plutil of macOS 15.8.3.

## Official run on December 24, 2026

macOS descends from OpenStep, and Apple's plutil still reads this format:

```text
$ plutil -lint hello.plist
$ plutil -convert json -o - hello.plist
hello.plist: OK
{"greeting":"Hello, World!"}
```

A copy without the closing brace was refused. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726783158) and [commands, output and SHA-256](verification/native_20261224_official.json).

## Reference run on October 8, 2026 (unofficial, not counted)

openstep-parser 2.0.3, an independent Python parser, read the same value. [Evidence](verification/result.json).

<details>
<summary>Earlier instructions and evidence</summary>

Parse an ASCII OpenStep property list and read greeting.

Canonical type `data`, language_id `598917541`.

Suggested toolchain: Python and openstep-parser.

From the example directory:

```sh
python verify.py
```

Expected result: dictionary with value Hello, World!.

The format with braces and semicolons is distinct from XML and binary plist.

Recorded status: syntax verified; behavior verified. Toolchain: Python 3.13.9 + openstep-parser 2.0.3. [Log](verification/result.json).

Sources:

- [OpenStep parser](https://github.com/kronenthaler/openstep-parser)

Install the dependencies in a separate directory:

```sh
python -m pip install openstep-parser==2.0.3
```

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.plist` | [hello.plist](hello.plist) verified |
| `.glyphs` | [hello.glyphs](variants/glyphs-cb9da07f/hello.glyphs) created; verification pending |
