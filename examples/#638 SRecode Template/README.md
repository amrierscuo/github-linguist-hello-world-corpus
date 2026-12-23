# #638 SRecode Template

Canonical entry and order from `reference/languages.yml`.

Upload a SRecode template and enter Hello, World!.

## Toolchain and reproduction

GNU Emacs 29.3 + bundled SRecode. Run from the example folder:

```sh
emacs -Q --batch --script verify.el
```

The Checker empowers Semantic, compile hello.srt with srecode-compile-file and inserts files:greeting with srecode-insert. Check the text produced by AUDIENCE dictionary resolution.

`-Q` disables the personal configuration of Emacs.

## State and Test

syntax and behavior verified `2026-10-08T23:33:35.675753+00:00`. Real result: `Hello, World!`.

[Verification log](verification/runtime.json) with commands, versions, output, exit code and SHA-256 of the files actually checked.

## Primary sources

- [https://raw.githubusercontent.com/emacs-mirror/emacs/master/etc/srecode/default.srt](https://raw.githubusercontent.com/emacs-mirror/emacs/master/etc/srecode/default.srt)

## Extension coverage

Suffix checks are recorded separately.

| Extension | File and status |
| --- | --- |
| `.srt` | [hello.srt](hello.srt) syntax and behavior verified |
