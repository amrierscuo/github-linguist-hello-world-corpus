# #280 HTML

## Latest recorded verification

Latest extension checks:
- `.htm`: Unchanged suffix variant; main example status unchanged. [Evidence](verification/native_20261104_followup_2e68746d.json).

Canonical entry `HTML`, type `markup`, language_id `146`.

Parse a valid HTML5 document and check the visible text of an h1 heading under main.

## Toolchain and reproduction

Existing html5lib strict HTML5 tree builder, 1.1. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

html5lib 1.1 on Python 3.13.9. The document includes doctype, language, charset and title. The strict parser raises errors on non-conforming parsing.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
python -m pip install html5lib==1.1; python verify.py hello.html
```

Expected result: Zero parser errors; heading Hello, World!; PASS.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The test delegates tokenization and construction of the DOM to the existing HTML5 parser; it checks title, language and text of the heading. The semantic scope is the DOM with visible content, without claiming a visual rendering of the pixels.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://html.spec.whatwg.org/multipage/](https://html.spec.whatwg.org/multipage/)
- [https://html5lib.readthedocs.io/en/latest/](https://html5lib.readthedocs.io/en/latest/)
- [https://github.com/html5lib/html5lib-python](https://github.com/html5lib/html5lib-python)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.html` | [hello.html](hello.html) verified |
| `.hta` | [hello.hta](variants/ext-hta-2e687461/hello.hta) created; verification pending |
| `.htm` | [hello.htm](variants/ext-htm-2e68746d/hello.htm) syntax and behavior verified |
| `.html.hl` | [hello.html.hl](variants/ext-html-hl-2e68746d6c2e686c/hello.html.hl) created; verification pending |
| `.inc` | [hello.inc](variants/ext-inc-2e696e63/hello.inc) created; verification pending |
| `.xht` | [hello.xht](variants/ext-xht-2e786874/hello.xht) created; verification pending |
| `.xhtml` | [hello.xhtml](variants/ext-xhtml-2e7868746d6c/hello.xhtml) created; verification pending |
