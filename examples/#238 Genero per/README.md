# #238 Genero per

## Verification status

Syntax and behavior: **pending**. Four Js Genero, the official toolchain, has not run this sample. Since 2026-12-17 the corpus counts only a language's official or reference toolchain as verification. The Aubit4GL fcompile run recorded below used an independent, unofficial implementation, so it is kept as reference evidence and is not counted (reopened on 2026-12-18).

## Reference run on November 19, 2026 (unofficial, not counted)

The compatible form compiler accepted the recorded legacy SCREEN specification. The static label positions in its compiled XML reconstruct the exact greeting, with no graphical front end.

Run `A4GL_PACKER=XML fcompile hello.per`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave800_main.json).

[Prior attempt](verification/native_20261119_wave800_prior_attempt.json).

<details>
<summary>Earlier instructions and evidence</summary>

Entry and canonical order of the corpus's `reference/languages.yml`. Sources and fixtures are original.

## Goal

Compile a Genero form with a static LABEL Hello, World!.

hello.per declares a GRID and a static LABEL by item tag, identifier and TEXT. The goal is the content of the form; the file is not a 4GL program. Verification requires the original form compiler and front-end.

## Toolchain and reproduction

Genero BDL fglform and compatible front-end; actual versions to be recorded

Commands in the example folder with the tools available in PATH. Use a temporary copy for build and output; test dependencies are isolated in work.

```text
fglform hello.per
```

```text
Open hello.42f with OPEN WINDOW ... WITH FORM in a Genero BDL program.
```

## Expected result and status

The form shows the LABEL greeting_label with the Hello, World! text.

Artifact created: yes. syntax verified: no. behavior verified: no.

Documented source; no native parser/compiler/runtime was run for this item.

Blockers: Proprietary Genero form toolchain and front-end not set up; compilation/rendering pending.

## Primary sources

- https://4js.com/techdocs/fjs-fgl-manual/fgl-topics/c_fgl_FormSpecFiles_LABEL.html
- https://4js.com/online_documentation/fjs-fgl-manual-html/fgl-topics/c_fgl_FormSpecFiles_GRID.html

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.per` | [hello.per](hello.per) created; verification pending (unofficial reference run only) |

</details>
