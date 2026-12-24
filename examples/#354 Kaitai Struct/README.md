# #354 Kaitai Struct

Canonical entry `Kaitai Struct`, type `programming`, language_id `818804755`.

Compile a Kaitai Struct specification and read an original binary fixture with magic, length and UTF-8 string.

## Toolchain and reproduction

Official Kaitai Struct Scala compiler JavaScript build and Python runtime, compiler 0.11.0; kaitaistruct 0.11. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Official Kaitai Struct compiler 0.11.0, JavaScript build of the original Scala compiler, and kaitaistruct 0.11 Python runtime. greeting.bin contains the original bytes HW, 0x0d and thirteen greeting characters.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
npm install --prefix .tools kaitai-struct-compiler@0.11.0 js-yaml@4.1.0; python -m pip install kaitaistruct==0.11; node compile.cjs .tools build; python verify.py build greeting.bin
```

Expected result: Magic HW, length=13, message=Hello, World!, stream consumed; negative control and PASS.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The specification is compiled by the real compiler. The helper imports only the Python actually generated in build, reads the fixture, verifies the final position and the rejection of a wrong magic. The generated parser and the dependencies are not included in the corpus.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://doc.kaitai.io/user_guide.html](https://doc.kaitai.io/user_guide.html)
- [https://github.com/kaitai-io/kaitai_struct_compiler](https://github.com/kaitai-io/kaitai_struct_compiler)
- [https://doc.kaitai.io/lang_python.html](https://doc.kaitai.io/lang_python.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.ksy` | [greeting.ksy](greeting.ksy) verified |
