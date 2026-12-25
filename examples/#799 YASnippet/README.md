# #799 YASnippet

Canonical entry and order from `reference/languages.yml`.

Expand a YASnippet snippet with the default World.

## Toolchain and reproduction

GNU Emacs 29.3 + original YASnippet 0.14.0. Run from the example folder:

```sh
emacs -Q --batch --load <YASnippet-0.14.0>/yasnippet.el --load verify.el
```

Install the original YASnippet 0.14.0 and replace the path between angle brackets. The checker uses the original parser for metadata, registers the snippet in text-mode, expands the greeting trigger and verifies the full text and that placeholder 1 World is still active.

`-Q` disables the personal configuration of Emacs.

## State and Test

syntax and behavior verified `2026-10-08T23:33:35.865605+00:00`. Real result: `Hello, World!`.

[Verification log](verification/runtime.json) with commands, versions, output, exit code and SHA-256 of the files actually checked.

## Screenshot

![Screenshot of the YASnippet sample](verification/screenshot_20261224.png)

Complete window of GNU Emacs 29.3 with YASnippet 0.14.0, with its toolbar and scroll bars hidden. The snippet is above. The text that it wrote is below, and the word World is marked, because it can be typed over. The recorded test ran the same versions without a window.

GNU Emacs and YASnippet, © Free Software Foundation, Inc., GNU GPL 3.0 or later. The image is under the same license. The image is excluded from the project's MIT License. [GNU GPL 3.0](../../site/screenshots/licenses/GPL-3.0.txt), [Source of GNU Emacs 29.3](https://github.com/emacs-mirror/emacs/tree/emacs-29.3), [Source of YASnippet 0.14.0](https://github.com/joaotavora/yasnippet/tree/0.14.0).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/799.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726784555), [record with versions and SHA-256](verification/screenshot_20261224.json).

## Primary sources

- [https://joaotavora.github.io/yasnippet/snippet-development.html](https://joaotavora.github.io/yasnippet/snippet-development.html)

## Extension coverage

Suffix checks are recorded separately.

| Extension | File and status |
| --- | --- |
| `.yasnippet` | [hello.yasnippet](hello.yasnippet) syntax and behavior verified |
