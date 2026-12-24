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

## Primary sources

- [https://joaotavora.github.io/yasnippet/snippet-development.html](https://joaotavora.github.io/yasnippet/snippet-development.html)

## Extension coverage

Suffix checks are recorded separately.

| Extension | File and status |
| --- | --- |
| `.yasnippet` | [hello.yasnippet](hello.yasnippet) syntax and behavior verified |
