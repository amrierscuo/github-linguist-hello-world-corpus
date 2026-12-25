# #326 JSON5

## Verification status

Syntax and behavior: **verified** on December 24, 2026 with json5 2.2.3.

## Official run on December 24, 2026

The JSON5 project publishes this package as the reference implementation of its format:

```text
$ json5 hello.json5
{"greeting":"Hello, World!"}
```

A copy without the colon was refused on line 3. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726783156) and [commands, output and SHA-256](verification/native_20261224_official.json).

## Reference run on October 8, 2026 (unofficial, not counted)

The Python package json5 0.16.0, an independent parser, read the same value. [Evidence](verification/result.json).

<details>
<summary>Earlier instructions and evidence</summary>

Parse JSON5 with an unquoted key, a single-quoted string and a trailing comma.

Canonical type `data`, language_id `175`.

Suggested toolchain: Python 3.13 and json5 library.

From the example directory:

```sh
python verify.py
```

Expected result: Hello, World! and LF; object with correct greeting.

The artifact uses actual JSON5 characteristics.

Recorded status: syntax verified; behavior verified. Toolchain: Python 3.13.9 + json5 0.16.0. [Log](verification/result.json).

Sources:

- [JSON5 — specification](https://spec.json5.org/)
- [pyjson5 — implementation](https://github.com/dpranke/pyjson5)

Install the dependencies in a separate directory:

```sh
python -m pip install json5==0.16.0
```

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.json5` | [hello.json5](hello.json5) verified |
