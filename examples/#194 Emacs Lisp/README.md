# #194 Emacs Lisp

Canonical entry and order from `reference/languages.yml`.

Load an Emacs Lisp script in batch mode and print Hello, World! followed by a newline.

## Toolchain and reproduction

GNU Emacs 29.3. Run from the example folder:

```sh
emacs -Q --batch --script hello.el
emacs -Q --batch --load variants/ext-emacs-2e656d616373/hello.emacs
emacs -Q --batch --eval '(require '"'"'desktop)' --load variants/ext-emacs-desktop-2e656d6163732e6465736b746f70/hello.emacs.desktop --eval '(progn (unless (equal corpus-greeting "Hello, World!") (error "Wrong restored greeting")) (princ corpus-greeting))'
```

Three separate native invocations load the three suffixes. The first two print the greeting. The desktop fixture defines corpus-greeting: the check loads desktop.el and the complete file, then verifies and prints the restored variable. Graphical restoration of a session is not part of this test.

`-Q` disables the personal configuration of Emacs.

## State and Test

syntax and behavior verified `2026-10-08T23:33:35.178799+00:00`. Real result: `Hello, World!`.

[Verification log](verification/runtime.json) with commands, versions, output, exit code and SHA-256 of the files actually checked.

## Primary sources

- [https://github.com/emacs-mirror/emacs/blob/master/doc/lispref/streams.texi](https://github.com/emacs-mirror/emacs/blob/master/doc/lispref/streams.texi)

## Extension coverage

Suffix checks are recorded separately.

| Extension | File and status |
| --- | --- |
| `.el` | [hello.el](hello.el) syntax and behavior verified |
| `.emacs` | [hello.emacs](variants/ext-emacs-2e656d616373/hello.emacs) syntax and behavior verified |
| `.emacs.desktop` | [hello.emacs.desktop](variants/ext-emacs-desktop-2e656d6163732e6465736b746f70/hello.emacs.desktop) syntax and behavior verified |
