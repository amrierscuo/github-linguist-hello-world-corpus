# #518 PEG.js

## Latest recorded verification

Latest extension checks:
- `.peggy`: Peggy builds the parser and verifies exact greeting acceptance and rejection of a different input. [Evidence](verification/native_20261104_followup_2e7065676779.json).

Generate a parser from a PEG.js grammar and recognize the greeting.

Canonical type `programming`, language_id `81442128`.

Suggested toolchain: Node.js and Peggy.

From the example directory:

```sh
node verify.cjs
```

Expected result: greeting recognized, wrong input rejected.

Peggy is the compatible successor to PEG.js; the parser is generated from the original grammar.

Recorded status: syntax verified; behavior verified. Toolchain: Node.js 22.20.0 + Peggy. [Log](verification/result.json).

Sources:

- [Peggy documentation](https://peggyjs.org/documentation.html)

Install the dependencies in a separate directory:

```sh
npm install peggy
```

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.pegjs` | [hello.pegjs](hello.pegjs) verified |
| `.peggy` | [hello.peggy](variants/peggy-64f146b5/hello.peggy) syntax and behavior verified |