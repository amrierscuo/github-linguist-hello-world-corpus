# #510 Org

## Verification status

Syntax and behavior: **verified** on December 24, 2026 with Org 9.6.15 in GNU Emacs 29.3.

## Official run on December 24, 2026

Org is a part of GNU Emacs, and its own parser read the unchanged file:

```text
$ emacs --batch -l org hello.org --eval …   (complete line in the check script)
headline of level 1: Hello, World!
```

Every text is valid Org, so no copy can be refused. A copy without the star had no headline. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726783156) and [commands, output and SHA-256](verification/native_20261224_official.json).

## Reference run on October 8, 2026 (unofficial, not counted)

orgparse 0.5.20260926, an independent Python parser, read the same headline. [Evidence](verification/result.json).

<details>
<summary>Earlier instructions and evidence</summary>

Parse an Org document and retrieve the title of the first node.

Canonical type `prose`, language_id `267`.

Suggested toolchain: Python and orgparse.

From the example directory:

```sh
python verify.py
```

Expected result: a heading with text Hello, World!.

The verification certifies the parsing of the Org structure, without declaring an Emacs export.

Recorded status: syntax verified; behavior verified. Toolchain: Python 3.13.9 + orgparse 0.5.20260926. [Log](verification/result.json).

Sources:

- [Org syntax](https://orgmode.org/worg/dev/org-syntax.html)
- [orgparse](https://github.com/karlicoss/orgparse)

Install the dependencies in a separate directory:

```sh
python -m pip install orgparse
```

Install the dependencies in a separate directory:

```sh
python -m pip install orgparse==0.5.20260926
```

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.org` | [hello.org](hello.org) verified |
