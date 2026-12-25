# #418 Markdown

## Verification status

Syntax and behavior: **verified** on December 24, 2026 with Markdown.pl 1.0.1 and cmark 0.30.2.

## Official run on December 24, 2026

John Gruber created Markdown, and Markdown.pl is his own program. cmark is the reference implementation of the CommonMark specification. Both gave the same result:

```text
$ markdown hello.md
$ cmark hello.md
<h1>Hello, World!</h1>
```

Every text is valid Markdown, so no copy can be refused. A copy without the heading mark became a paragraph. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726783156) and [commands, output and SHA-256](verification/native_20261224_official.json).

## Reference run on October 8, 2026 (unofficial, not counted)

markdown-it-py 4.2.0, an independent converter, gave the same HTML. [Evidence](verification/result.json).

## Checks of the other extensions

- `.markdown`: Original suffix variant; main example unchanged. [Evidence](verification/native_20261104_followup_2e6d61726b646f776e.json).
- `.mdown`: Original suffix variant; main example unchanged. [Evidence](verification/native_20261104_followup_2e6d646f776e.json).
- `.mdwn`: Original suffix variant; main example unchanged. [Evidence](verification/native_20261104_followup_2e6d64776e.json).
- `.mkd`: Unchanged suffix variant; main example status unchanged. [Evidence](verification/native_20261104_followup_2e6d6b64.json).
- `.mkdn`: Unchanged suffix variant; main example status unchanged. [Evidence](verification/native_20261104_followup_2e6d6b646e.json).
- `.mkdown`: Unchanged suffix variant; main example status unchanged. [Evidence](verification/native_20261104_followup_2e6d6b646f776e.json).

<details>
<summary>Earlier instructions and evidence</summary>

Parse CommonMark Markdown and render the greeting as an HTML heading.

Canonical type `prose`, language_id `222`.

Suggested toolchain: Python 3.13 and markdown-it-py.

From the example directory:

```sh
python verify.py
```

Expected result: HTML <h1>Hello, World!</h1> and LF; stdout greeting and LF.

The README is documentation; hello.md is the separate primary Markdown artifact.

Recorded status: syntax verified; behavior verified. Toolchain: Python 3.13.9 + markdown-it-py 4.2.0. [Log](verification/result.json).

Sources:

- [CommonMark — specification](https://spec.commonmark.org/0.31.2/)
- [markdown-it-py — engine](https://github.com/executablebooks/markdown-it-py)

Install the dependencies in a separate directory:

```sh
python -m pip install markdown-it-py==4.2.0
```

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.md` | [hello.md](hello.md) verified |
| `.livemd` | [hello.livemd](variants/livemd-1b19eac1/hello.livemd) created; verification pending |
| `.markdown` | [hello.markdown](variants/markdown-7e4cc6af/hello.markdown) syntax and behavior verified |
| `.mdown` | [hello.mdown](variants/mdown-c553b9ee/hello.mdown) syntax and behavior verified |
| `.mdwn` | [hello.mdwn](variants/mdwn-d13c3a39/hello.mdwn) syntax and behavior verified |
| `.mkd` | [hello.mkd](variants/mkd-ce2bdbce/hello.mkd) syntax and behavior verified |
| `.mkdn` | [hello.mkdn](variants/mkdn-ba8fcdf1/hello.mkdn) syntax and behavior verified |
| `.mkdown` | [hello.mkdown](variants/mkdown-f8609122/hello.mkdown) syntax and behavior verified |
| `.ronn` | [hello.ronn](variants/ronn-8655d3d6/hello.ronn) created; verification pending |
| `.scd` | [hello.scd](variants/scd-4dd9ca08/hello.scd) created; verification pending |
| `.workbook` | [hello.workbook](variants/workbook-18c428ee/hello.workbook) created; verification pending |
