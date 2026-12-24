# #128 CoNLL-U

Canonical entry `CoNLL-U`, type `data`, `language_id: 421026389`.

Represent Hello, World! as four CoNLL-U tokens with a UD tree and reconstruct the text exactly using SpaceAfter.

## Toolchain and reproduction

Original Universal Dependencies udtools validator and existing conllu reader, 0.2.8; 6.0.0. Test environment: **Windows x64**.

In a venv: python -m pip install udtools==0.2.8 conllu==6.0.0. udvalidate is the entry point of the original UniversalDependencies/tools package. The local test invokes the same udtools.cli.main function from Python isolated under work.

Command/procedure from the example directory, except the build directory explicitly indicated:

```text
udvalidate --lang en --level 3 hello.conllu; python verify.py hello.conllu
```

Expected result: Original validator: *** PASSED ***; reconstruction Hello, World!; PASS of the assertions on the token World and on the root.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The original validator checks level 3: format, tree and universal annotations. Complete linguistic validation of the later levels is not claimed. verify.py uses the existing conllu parser and checks detokenization, root and vocative; the annotations are a small original teaching example, not an external treebank.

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

- [https://universaldependencies.org/format.html](https://universaldependencies.org/format.html)
- [https://github.com/UniversalDependencies/tools/tree/master/udtools](https://github.com/UniversalDependencies/tools/tree/master/udtools)
- [https://universaldependencies.org/u/dep/vocative.html](https://universaldependencies.org/u/dep/vocative.html)
- [https://github.com/EmilStenstrom/conllu](https://github.com/EmilStenstrom/conllu)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.conllu` | [hello.conllu](hello.conllu) verified |
| `.conll` | [hello.conll](variants/ext-conll-2e636f6e6c6c/hello.conll) created; verification pending |
