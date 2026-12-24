# #381 Less

Compile Less and render Hello, World! with a CSS pseudo-element.

## Toolchain

less 4.9.1; Node 22.20.0; Chrome 154.0.8037.98

## Commands and procedure

npm install; npx lessc hello.less build/hello.css; copy hello.html into build and open it with Chrome; check #result

## Expected result

content of:before is Hello, World!; color rgb( 18, 69, 120 ); pass=true.

## Status

syntax and behavior verified.

The file uses Less variables, interpolation and nesting. The original compiler generates CSS; Chromium loads the CSS and checks the real style/computed content. hello.html is the consumer/checker; compiled CSS and browser profile are only in work.

Actual verification of 2026-10-08T12:49:26.160251+00:00 on Windows x64: [log](verification/result.json).
The log keeps the SHA-256 of sources and checker, the actual versions and commands, exit codes, stdout/stderr and test limits.

## Primary sources

- [https://lesscss.org/usage/](https://lesscss.org/usage/)
- [https://lesscss.org/features/](https://lesscss.org/features/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.less` | [hello.less](hello.less) verified |
