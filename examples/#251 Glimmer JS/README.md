# #251 Glimmer JS

## Verified on November 18, 2026

The content-tag compiler and host transpiler processed the unchanged original source. A standalone Glimmer runtime mounted its compiled template and the heading contained the exact greeting.

Run `node render.cjs hello.gjs`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

[Earlier evidence](verification/result.json).

<details>
<summary>Earlier instructions and evidence</summary>

Define a template-only Glimmer JS component with Hello, World! title.

## Toolchain

Node.js v22.20.0; content-tag 4.2.1, @glimmer/syntax 0.95.0, @babel/core 8.0.7, @babel/preset-typescript 8.0.7

## Commands and procedure

npm install; node check.cjs; integrate hello.gjs as a component in a compatible Ember app and render it

## Expected result

The parser accepts template-tag and the generated JavaScript; the Ember runtime renders <h1>Hello, World!</h1>.

## Status

syntax verified; behavioral verification pending.

content-tag uses the Rust/SWC preprocessor in WASM; Glimmer analyzes the template and Babel the generated host code. The title in the template AST is verified. This compilation/parsing test does not attest to the rendering of the Ember component, which remains pending.

Actual verification of 2026-10-08T12:17:25.190660+00:00 on Windows x64: [log](verification/result.json).
The log keeps the SHA-256 of sources and checker, the actual versions and commands, exit codes, stdout/stderr and test limits.

Remaining requirements:
- Ember application/runtime DOM rendering not yet performed.

## Primary sources

- [https://github.com/ember-cli/ember-template-imports](https://github.com/ember-cli/ember-template-imports)
- [https://github.com/embroider-build/content-tag](https://github.com/embroider-build/content-tag)
- [https://github.com/glimmerjs/glimmer-vm](https://github.com/glimmerjs/glimmer-vm)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.gjs` | [hello.gjs](hello.gjs) Syntax and behavior verified |

</details>
