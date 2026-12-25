# #786 XML Property List

## Verification status

Syntax and behavior: **verified** on December 24, 2026 with plutil of macOS 15.8.3.

## Official run on December 24, 2026

Apple created this format, and plutil is its own program for it:

```text
$ plutil -lint hello.plist
$ plutil -extract greeting raw -o - hello.plist
hello.plist: OK
Hello, World!
```

A copy without a closing tag was refused. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726783158) and [commands, output and SHA-256](verification/native_20261224_official.json).

## Reference run on October 8, 2026 (unofficial, not counted)

plistlib of Python's standard library read the same value. [Evidence](verification/toolchain.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry and order from reference/languages.yml. The source and fixtures are original.

## Goal

Parse an XML Property List and read Hello, World!.

plist1.0 document with a dictionary and a string. The plistlib decoder reads the value without downloading the external DTD.

## Toolchain and reproduction

Original plistlib of the Python standard library; version in the log

Commands from the example folder; use tools installed in PATH and a temporary copy for build/output. The test dependencies are isolated in work.

```text
python verify.py
```

## Expected result and status

Dictionary {greeting: Hello, World!}.

Artifact created: yes. syntax verified: yes. behavior verified: yes.

The verification/toolchain.json log records SHA-256 of the sources, provenance and versions, actual commands, exit/stdout/stderr and test scope.

## Primary sources

- https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/PropertyLists/Introduction/Introduction.html

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.plist` | [hello.plist](hello.plist) verified |
| `.stTheme` | [hello.stTheme](variants/sttheme-0e334249/hello.stTheme) created; verification pending |
| `.tmCommand` | [hello.tmCommand](variants/tmcommand-e3f4e751/hello.tmCommand) created; verification pending |
| `.tmLanguage` | [hello.tmLanguage](variants/tmlanguage-01c07e1d/hello.tmLanguage) created; verification pending |
| `.tmPreferences` | [hello.tmPreferences](variants/tmpreferences-dbf56f6e/hello.tmPreferences) created; verification pending |
| `.tmSnippet` | [hello.tmSnippet](variants/tmsnippet-e9563c64/hello.tmSnippet) created; verification pending |
| `.tmTheme` | [hello.tmTheme](variants/tmtheme-86bf8af9/hello.tmTheme) created; verification pending |
