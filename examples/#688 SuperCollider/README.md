# #688 SuperCollider

The script concatenates two strings and prints `Hello, World!` in the post window of SuperCollider. The `.sc` variant defines a real `CorpusGreeting` class whose `message` method returns the same text.

Canonical type `programming`, language_id `361`.

## Toolchain and reproduction

Tests performed with sclang 3.13.0 and SCClassLibrary of the official Ubuntu noble `1:3.13.0+repack-1ubuntu3` package, in Ubuntu 24.04 WSL2. Toolchain and dependencies are extracted in an isolated work directory; verification uses a normal user.

With SuperCollider installed and from the example folder:

```sh
QT_QPA_PLATFORM=offscreen sclang -D hello.scd
```

For the `.sc` class, add `variants/sc-4a5e9bf6` to an isolated class library and include the toolchain's SCClassLibrary. Set the actual paths to both directories in `class-library.yaml`:

```yaml
includePaths:
  - /path/to/SCClassLibrary
  - /path/to/example/variants/sc-4a5e9bf6
excludePaths: []
excludeDefaultPaths: true
postInlineWarnings: false
```

Run the driver from the example folder:

```sh
QT_QPA_PLATFORM=offscreen sclang -D -l class-library.yaml verification/run_class.scd
```

The compilation of the library includes `hello.sc`; the driver invokes `CorpusGreeting.message.postln`. Both tests print a `Hello, World!` line and end with exit code 0. No need to start an audio server.

## Status and evidence

syntax and behavior verified separately for `.scd` and `.sc`.

[Updated native log](verification/resume_native.json) with real commands, timestamp UTC, stdout/stderr, configurations, versions and SHA256 of official sources and dependencies. In the extracted toolchain, a local `qt.conf` configures the process paths, resources and translations of Qt.

The WSL warnings about realtime scheduling and about the permissions of the XDG runtime directory do not prevent the programs from exiting with 0. The test covers strings and class methods; it does not certify audio synthesis or device access. The [previous probes](verification/native.json) are kept as historical evidence.

## Screenshot

![Screenshot of the SuperCollider sample](verification/screenshot_20261224.png)

Complete window of the SuperCollider IDE 3.13.0 after it ran the sample, with its text size set to 13. The greeting is in the post window at the right. The help panel was closed. The recorded test ran the same version without a window.

SuperCollider, by its developers, GNU GPL 3.0. The image is under the same license. The image is excluded from the project's MIT License. [GNU GPL 3.0](../../site/screenshots/licenses/GPL-3.0.txt), [Source of SuperCollider 3.13.0](https://github.com/supercollider/supercollider/tree/Version-3.13.0).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/688.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726784536), [record with versions and SHA-256](verification/screenshot_20261224.json).

## Primary sources

- [String in SuperCollider](https://doc.sccode.org/Classes/String.html)
- [Writing classes](https://doc.sccode.org/Guides/WritingClasses.html)
- [LanguageConfig](https://doc.sccode.org/Classes/LanguageConfig.html)
- [Official Ubuntu package](https://packages.ubuntu.com/noble/supercollider-language)
- [Deployment QtWebEngine5.15](https://doc.qt.io/archives/qt-5.15/qtwebengine-deploying.html)

## Extension coverage

Each suffix maintains its own test; the pending variants do not inherit verifications.

| Extension | File and status |
| --- | --- |
| `.sc` | [hello.sc](variants/sc-4a5e9bf6/hello.sc) syntax and behavior verified |
| `.scd` | [hello.scd](hello.scd) syntax and behavior verified |
