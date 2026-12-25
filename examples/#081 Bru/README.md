# #081 Bru

Send a local GET request to hello.txt with Bruno and verify in the request test that the response contains Hello, World!.

## Toolchain

Node.js v22.20.0; @usebruno/lang 0.40.0; @usebruno/cli 4.2.1; Python stdlib HTTP fixture 3.13.9

## Commands and procedure

The commands must be run from the example folder. `npm install` installs
the parser and CLI locally at the versions pinned in package.json. `node check.cjs`
checks the Bru file format. Start the fixture in a terminal:

```sh
python -m http.server 8765 --bind 127.0.0.1
```

Then, from another terminal in the same folder:

```sh
npx bru run hello.bru --noproxy --sandbox=safe
```

Stop the server when the test ends. The recorded verification started
and automatically closed an equivalent fixture, and executed a request
and the real Bruno test. No external credentials or endpoints are required.

## Expected result

One GET request returned HTTP 200. The body was Hello, World! followed by a newline. The response greeting test passed with exit code 0.

## Status

syntax and behavior verified.

The server is a temporary loopback fixture that serves hello.txt. The parser and the runner are the official Bruno ones. The node check.cjs command checks the format; the bru command also performs HTTP and tests.

Actual verification of 2026-10-08T11:38:40.631298+00:00 on Windows x64: [log](verification/result.json).
The log includes the SHA-256 hashes of the source and the checkers, versions, commands, exit codes, stdout, stderr and test limits.

## Screenshot

![Screenshot of the Bru sample](verification/screenshot_20261224.png)

Complete window of Bruno 4.2.1 after it sent the request of the sample. The answer is at the right. It came from a small test server on the same computer, which held the file hello.txt of this example. The recorded test used the command-line program with the same version number, on Windows.

Bruno, © 2022 Anoop M D, Anusree P S and Contributors, MIT License. Icons: Tabler Icons, © 2020-2022 Paweł Kuna, MIT License. Both notices are kept with the image. Dog logo: OpenMoji, CC BY-SA 4.0. Bruno is a trademark of Anoop M D. The image is excluded from the project's MIT License. [Bruno notice](../../site/screenshots/Bruno-MIT.txt), [Tabler Icons notice](../../site/screenshots/Tabler-MIT-2022.txt), [Bruno](https://www.usebruno.com/), [OpenMoji](https://openmoji.org/), [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/081.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51675652913/job/159738507329), [record with versions and SHA-256](verification/screenshot_20261224.json).

## Primary sources

- [https://docs.usebruno.com/bru-lang/overview](https://docs.usebruno.com/bru-lang/overview)
- [https://docs.usebruno.com/bru-cli/run/options](https://docs.usebruno.com/bru-cli/run/options)
- [https://github.com/usebruno/bruno](https://github.com/usebruno/bruno)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.bru` | [hello.bru](hello.bru) verified |
