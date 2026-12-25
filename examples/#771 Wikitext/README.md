# #771 Wikitext

## Verification status

Syntax and behavior: **verified** on December 24, 2026 with MediaWiki 1.47.1.

## Official run on December 24, 2026

Wikitext is the format of MediaWiki. A new, empty MediaWiki turned the unchanged page into HTML, shortened here:

```text
$ php maintenance/run.php parse < hello.mediawiki
<h1 id="Greeting">Greeting</h1>
<p>Hello, World!
</p>
```

Every text is valid Wikitext, so no copy can be refused. A copy without the equals signs had no heading. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726783156) and [commands, output and SHA-256](verification/native_20261224_official.json).

## Reference run on October 8, 2026 (unofficial, not counted)

mwparserfromhell 0.7.2, an independent Python parser, read the same title and text. [Evidence](verification/native.json).

## Checks of the other extensions

- `.wiki`: mwparserfromhell: heading AST and extracted plain-text greeting, not full MediaWiki rendering. [Evidence](verification/native_20261104_followup_2e77696b69.json).
- `.wikitext`: mwparserfromhell: heading AST and extracted plain-text greeting, not full MediaWiki rendering. [Evidence](verification/native_20261104_followup_2e77696b6974657874.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Wikitext`, type `prose`, language_id `228`.

Original Wikitext page with a Greeting title and greeting text in the body.

## Toolchain and reproduction

mwparserfromhell / Python 3.13.9, 0.7.2. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Python 3.13.9 and mwparserfromhell 0.7.2 in an isolated environment.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
python verify.py
```

Expected result: Title Greeting, text Hello, World! and PASS.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The existing Wikitext parser builds the AST; the driver checks the title and the text obtained from strip_code. The goal is the source page and its text view, without claiming an HTML rendering by the MediaWiki server.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://www.mediawiki.org/wiki/Help:Formatting](https://www.mediawiki.org/wiki/Help:Formatting)
- [https://mwparserfromhell.readthedocs.io/en/latest/](https://mwparserfromhell.readthedocs.io/en/latest/)

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.mediawiki` | [hello.mediawiki](hello.mediawiki) verified |
| `.wiki` | [hello.wiki](variants/wiki-161d167f/hello.wiki) syntax and behavior verified |
| `.wikitext` | [hello.wikitext](variants/wikitext-b2a94597/hello.wikitext) syntax and behavior verified |
