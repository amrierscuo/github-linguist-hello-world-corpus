# #638 SRecode Template

Canonical entry and order from `reference/languages.yml`.

Load an SRecode template and insert Hello, World!.

## Toolchain and reproduction

GNU Emacs 29.3 + bundled SRecode. Run from the example folder:

```sh
emacs -Q --batch --script verify.el
```

The checker enables Semantic, compiles hello.srt with srecode-compile-file and inserts file:greeting with srecode-insert. Check the text produced by AUDIENCE dictionary resolution.

`-Q` disables the personal configuration of Emacs.

## State and Test

syntax and behavior verified `2026-10-08T23:33:35.675753+00:00`. Real result: `Hello, World!`.

[Verification log](verification/runtime.json) with commands, versions, output, exit code and SHA-256 of the files actually checked.

## Screenshot

![Screenshot of the SRecode Template sample](verification/screenshot_20261224.png)

Complete window of GNU Emacs 29.3 with its toolbar and scroll bars hidden. The template is above, and the text that SRecode made from it is below. The recorded test ran the same version without a window.

GNU Emacs, © Free Software Foundation, Inc., GNU GPL 3.0 or later. The image is under the same license. The image is excluded from the project's MIT License. [GNU GPL 3.0](../../site/screenshots/licenses/GPL-3.0.txt), [Source of GNU Emacs 29.3](https://github.com/emacs-mirror/emacs/tree/emacs-29.3).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/638.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726784530), [record with versions and SHA-256](verification/screenshot_20261224.json).

## Primary sources

- [https://raw.githubusercontent.com/emacs-mirror/emacs/master/etc/srecode/default.srt](https://raw.githubusercontent.com/emacs-mirror/emacs/master/etc/srecode/default.srt)

## Extension coverage

Suffix checks are recorded separately.

| Extension | File and status |
| --- | --- |
| `.srt` | [hello.srt](hello.srt) syntax and behavior verified |
