# #130 CoffeeScript

## Latest recorded verification

Latest extension checks:
- `._coffee`: Unchanged suffix variant; main example status unchanged. [Evidence](verification/native_20261104_followup_2e5f636f66666565.json).
- `.cake`: Original .cake copied byte-identically as Cakefile. Official Cake task executed; main example unchanged. [Evidence](verification/native_20261104_followup_2e63616b65.json).

Canonical entry `CoffeeScript`, type `programming`, `language_id: 63`.

Interpolate the recipient in a CoffeeScript string, compile to JavaScript and print the greeting with Node.

## Toolchain and reproduction

Official CoffeeScript compiler with Node.js runtime, CoffeeScript version 2.7.0. Test environment: **Windows x64**.

CoffeeScript 2.7.0 and Node.js 22.20.0. Run the commands in a working copy: the corpus does not include node_modules or the generated JavaScript.

Command/procedure from the example directory, except the build directory explicitly indicated:

```text
npm install --prefix .tools coffeescript@2.7.0; node .tools/node_modules/coffeescript/bin/coffee --compile --output build hello.coffee; node build/hello.js
```

Expected result: Compilation exit 0; runtime exit 0; Hello, World! followed by a newline.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The official CoffeeScript compiler produced the JavaScript from the original .coffee source. Node ran that separate product; no equivalent JavaScript is rewritten by hand as evidence.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, exit codes, stdout/stderr,
toolchain versions and SHA-256 values for the artifacts. The `path_normalization` property documents
local path replacements. `<corpus>` identifies the related files included in the
final corpus, which were first verified in the staging directory.
The sources remain those identified by checksums. Availability checks of the
tools alone do not attest parsing or execution.
Dependencies and products stay in the work directory and are not included in the corpus.

## Primary sources

- [https://coffeescript.org/#installation](https://coffeescript.org/#installation)
- [https://coffeescript.org/#strings](https://coffeescript.org/#strings)
- [https://github.com/jashkenas/coffeescript](https://github.com/jashkenas/coffeescript)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.coffee` | [hello.coffee](hello.coffee) verified |
| `._coffee` | [hello._coffee](variants/ext-coffee-2e5f636f66666565/hello._coffee) syntax and behavior verified |
| `.cake` | [hello.cake](variants/ext-cake-2e63616b65/hello.cake) syntax and behavior verified |
| `.cjsx` | [hello.cjsx](variants/ext-cjsx-2e636a7378/hello.cjsx) created; verification pending |
| `.coffee.erb` | [hello.coffee.erb](variants/ext-coffee-erb-2e636f666665652e657262/hello.coffee.erb) created; verification pending |
| `.iced` | [hello.iced](variants/ext-iced-2e69636564/hello.iced) created; verification pending |
