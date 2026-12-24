# #648 Sass

Compile indented Sass to CSS with the greeting in the generated content.

## Toolchain

Dart Sass 1.105.1; Node.js22.20.0; Chrome154.0.8037.98

## Procedure

npm install sass; node verify.cjs build/hello.css; copy verify.html into build and open it with Chrome; data-pass must be true

## Expected result

The generated CSS contains #greeting::before and content: "Hello, World!".

## Status

syntax and behavior verified.

Original Dart Sass compiler and verification of the generated content in the real Chromium CSS engine; CSS/browser profile remain in work.

Real check 2026-10-08T13:24:10.648526+00:00: [log](verification/result.json).
The log includes SHA-256 of sources/checker, versions, commands, exit codes, stdout/stderr and the scope of the check.

## Primary sources

- [https://sass-lang.com/documentation/syntax/](https://sass-lang.com/documentation/syntax/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.sass` | [hello.sass](hello.sass) verified |
