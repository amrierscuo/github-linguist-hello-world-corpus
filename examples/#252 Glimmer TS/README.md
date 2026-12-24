# #252 Glimmer TS

## Verified on November 18, 2026

The content-tag compiler and host transpiler processed the unchanged original source. A standalone Glimmer runtime mounted its compiled template and the heading contained the exact greeting.

Run `node render.cjs hello.gts`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

[Earlier evidence](verification/result.json).

<details>
<summary>Earlier instructions and evidence</summary>

Define a Glimmer TS component with greeting typed as string and interpolation in the title.

## Toolchain

Node.js v22.20.0; content-tag 4.2.1, @glimmer/syntax 0.95.0, @babel/core 8.0.7, @babel/preset-typescript 8.0.7

## Commands and procedure

npm install; node check.cjs; integrate hello.gts into an Ember app with Glint/TypeScript and render it

## Expected result

Parser accepts TypeScript/template-tag; Glint type check; runtime renders the title as Hello, World!.

## Status

syntax verified; behavioral verification pending.

SWC/content-tag and Babel TypeScript really analyze the file; Glimmer resolves the AST structure {{greeting}}. Babel removes the annotation but is not a complete type checker. Glint type check and Ember DOM rendering remain pending.

Actual verification of 2026-10-08T12:17:25.882443+00:00 on Windows x64: [log](verification/result.json).
The log keeps the SHA-256 of sources and checker, the actual versions and commands, exit codes, stdout/stderr and test limits.

Remaining requirements:
- Ember application/runtime DOM rendering not yet performed.
- Glint/TypeScript full type check pending.

## Primary sources

- [https://github.com/ember-cli/ember-template-imports](https://github.com/ember-cli/ember-template-imports)
- [https://github.com/embroider-build/content-tag](https://github.com/embroider-build/content-tag)
- [https://typed-ember.gitbook.io/glint](https://typed-ember.gitbook.io/glint)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.gts` | [hello.gts](hello.gts) Syntax and behavior verified |

</details>
