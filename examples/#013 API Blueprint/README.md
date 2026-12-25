# #013 API Blueprint

## Verification status

Syntax and behavior: **verified** on December 25, 2026 with Drafter.js 3.2.0.

## Official run on December 25, 2026

Apiary made API Blueprint, and Drafter is its own parser. It read the unchanged file without warnings, and `verify.cjs` compared the result with the contract:

```text
$ npm install --prefix .tools --ignore-scripts --no-audit --no-fund drafter.js@3.2.0
$ node verify.cjs .tools/node_modules/drafter.js
Drafter: valid, no warnings
AST: GET /hello -> 200 text/plain; body = Hello, World! + LF
```

A copy without the API name was refused: expected API name. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51840617014/job/160270354682) and [commands, output and SHA-256](verification/native_20261225_official.json).

Limits:

- Two names in the sample were Italian. They were translated into English on this day; the contract is the same.
- The sample describes an API. No server was started.

## Earlier run on October 8, 2026

The same parser ran on Windows with the Italian names in the file and gave the same result. [Evidence](verification.log).

<details>
<summary>Earlier instructions and evidence</summary>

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

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.apib` | [hello.apib](hello.apib) verified |
