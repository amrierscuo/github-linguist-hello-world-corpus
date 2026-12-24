# #185 Edge

Render an Edge template replacing target with World and obtain Hello, World!.

Canonical type `markup`, language_id `460509620`.

Suggested toolchain: Node.js 22 and edge.js 6.5.1.

From the example directory:

```sh
node verify.cjs
```

Expected result: exact stdout `Hello, World!\n`, exit code 0.

The data passed to the renderer is local and constant. No web server is started.

Recorded status: syntax verified; behavior verified. Toolchain: Node.js 22.20.0 + edge.js 6.5.1. See [log](verification/verification.log).

Sources for the language/format and original implementations:

- [Edge — engine documentation](https://edgejs.dev/docs/introduction)
- [Edge — implementation](https://github.com/edge-js/edge)

Install the dependencies in a separate directory:

```sh
npm install --ignore-scripts --no-audit --no-fund edge.js@6.5.1
```

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.edge` | [hello.edge](hello.edge) verified |
