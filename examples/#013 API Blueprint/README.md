# #013 API Blueprint

`hello.apib` describes a `GET /hello` resource with an HTTP 200 response, type
`text/plain` and body `Hello, World!` followed by a line break.
It is an API contract; it does not start an HTTP server.

## Toolchain and command

It requires Node.js and the official parser Drafter.js 3.2.0, the JavaScript version
compiled from the C++ parser of API Blueprint. You can install it locally:

```powershell
npm install --prefix .tools --ignore-scripts --no-audit --no-fund drafter.js@3.2.0
node verify.cjs .tools/node_modules/drafter.js
```

`verify.cjs` first asks Drafter to validate the document without diagnostics,
then verifies in its AST the method, path, status, type and body of the response.
It does not implement a parser of the format.

## Verification performed

The syntax and semantics of the **document contract** were verified on Windows with
Drafter.js 3.2.0. Expected result and observed:

```text
Drafter: valid, no warnings
AST: GET /hello -> 200 text/plain; body = Hello, World! + LF
```

This check does not prove the behavior of a server: this example does not
contain one. Parser files are in a working directory external to the corpus;
origin, SHA-256 and executed command are recorded in `verification.log`.

## Primary sources

- [API Blueprint: specification](https://apiblueprint.org/documentation/specification.html)
- [API Blueprint: parsing tools](https://apiblueprint.org/developers.html)
- [Official Drafter.js repository and parseSync/validateSync API](https://github.com/apiaryio/drafter.js)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.apib` | [hello.apib](hello.apib) verified |
