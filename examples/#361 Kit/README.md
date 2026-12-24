# #361 Kit

## Verified on December 19, 2026 with CodeKit 3.38

The official CodeKit 3.38 compiled the unchanged `hello.kit` with 0 errors and 0 warnings and wrote `<p>Hello, World!</p>`. [Evidence](verification/native_20261219_codekit.json), [screenshot](verification/native_20261219_codekit.png) and [public run](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/50476698089).

## Earlier run on November 18, 2026 (grunt-codekit 1.2.1, unofficial, superseded)

The compatible Kit renderer executed the original declaration and interpolation. The resulting paragraph contained the exact greeting.

Run `grunt codekit`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Entry and canonical order of the corpus's `reference/languages.yml`. Sources and fixtures are original.

## Goal

Render a Kit template with an audience variable and get the Hello, World! paragraph.

The directives are special Kit comments: assigning $audience and replacing the variable. The greeting does not depend on ordinary comments ignored by HTML.

## Toolchain and reproduction

CodeKit 3.38 for macOS

Commands in the example folder with the tools available in PATH. Use a temporary copy for build and output; test dependencies are isolated in work.

```text
codekit-cli process hello.kit
```

## Expected result and status

The HTML contains <p> Hello, World! </p>.

Artifact created: yes. syntax verified: yes. behavior verified: yes.

## Primary sources

- https://codekitapp.com/help/kit/index.html
- https://github.com/bdkjones/Kit

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.kit` | [hello.kit](hello.kit) Syntax and behavior verified |

</details>
