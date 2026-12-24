# #139 Creole

Canonical entry `Creole`, type `prose`, `language_id: 71`.

Render a Creole 1.0 document with a heading, the greeting in bold and a sentence in italics.

## Toolchain and reproduction

Existing creoleparser Creole 1.0 renderer with Genshi, 0.7.5; 0.7.11. Test environment: **Windows x64**.

Python 3.13.9, creoleparser 0.7.5 and Genshi 0.7.11. Isolated dependencies in work; to reproduce use a venv. The renderer returns UTF - 8 bytes, which verify.py decodes before the assertions.

Command/procedure from the example directory, except the build directory explicitly indicated:

```text
python -m pip install creoleparser==0.7.5; python verify.py hello.creole
```

Expected result: HTML with <h1>Greeting</h1>, <strong>Hello, World!</strong> and the control <em>A small Creole document.</em>; PASS.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

It is the existing Creole 1.0 parser/renderer, which is permissive with generic text. The test concerns the acceptance and rendering of the three declared structures, not a universal strict validator for all wiki extensions.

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

- [https://github.com/wikiotics/creoleparser](https://github.com/wikiotics/creoleparser)
- [https://creoleparser.readthedocs.io/en/latest/](https://creoleparser.readthedocs.io/en/latest/)
- [https://www.wikicreole.org/wiki/Creole1.0](https://www.wikicreole.org/wiki/Creole1.0)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.creole` | [hello.creole](hello.creole) verified |
