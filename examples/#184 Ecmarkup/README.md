# #184 Ecmarkup

Compile an Ecmarkup document with a numbered clause containing Hello, World!.

Canonical type `markup`, language_id `844766630`.

Suggested toolchain: Node.js 22 and ecmarkup 23.x.

From the example directory:

```sh
ecmarkup hello.html build/hello.html
```

Expected result: final HTML document containing the sec-greeting clause and the paragraph Hello, World!.

It is a minimal markup specification, without algorithms or claims about ECMAScript. The check requires Ecmarkup, not only a generic HTML parser.

Recorded status: syntax verified; behavior verified. Toolchain: Node.js 22.20.0 + ecmarkup 23.0.2. See [log](verification/verification.log).

Sources for the language/format and original implementations:

- [Ecmarkup — TC39 project](https://github.com/tc39/ecmarkup)

Install the dependencies in a separate directory:

```sh
npm install --ignore-scripts --no-audit --no-fund ecmarkup@23.0.2
```

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.html` | [hello.html](hello.html) verified |
