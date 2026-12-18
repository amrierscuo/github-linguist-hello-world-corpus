# #361 Kit

## Verification status

Syntax and behavior: **pending**. CodeKit, the official toolchain, has not run this sample. Since 2026-12-17 the corpus counts only a language's official or reference toolchain as verification. The grunt-codekit 1.2.1 run recorded below used an independent, unofficial implementation, so it is kept as reference evidence and is not counted (reopened on 2026-12-18).

## Reference run on November 18, 2026 (unofficial, not counted)

The compatible Kit renderer executed the original declaration and interpolation. The resulting paragraph contained the exact greeting.

Run `grunt codekit`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Voice and canonical order of the `reference/languages.yml` of the corpus.Sources and fixtures are original.

## Goal

Render a Kit template with variable audience and get the Hello, World! paragraph.

The directives are special comments Kit: assigning $audience and replacing the variable. Greeting does not depend on ordinary comments ignored by HTML.

## Toolchain and reproduction

CodeKit con compiler Kit originale; versione da registrare

Commands in the example folder with the tools available in PATH. Use a temporary copy for build and output; test dependencies are isolated in work.

```text
Compilare hello.kit con CodeKit/Kit.
```

## Expected result and status

HTML contains <p> Hello, World! </p>.

Artifact created: yes. syntax verified: no. behavior verified: no.

Documented source; no native parser/compilatore/runtime performed for this item.

Commitments: Original Compiler Kit written for Cocoa/macOS unavailable; maker not executed.

## Primary sources

- https://codekitapp.com/help/kit/index.html
- https://github.com/bdkjones/Kit

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.kit` | [hello.kit](hello.kit) created; verification pending (unofficial reference run only) |

</details>
