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

## Screenshot

![Screenshot of the Kaitai Struct sample](verification/screenshot_20261224.png)

Kaitai Web IDE with the Kaitai Struct compiler 0.11.0, run from a local copy. The sample is at the top left, and the values that it reads from greeting.bin are below it. The bytes are at the right, and those of the message were selected. The list of files was left out. The recorded test used the same compiler on Windows, without the Web IDE.

Kaitai Web IDE, by the Kaitai Project, GNU GPL 3.0. The image is under the same license. The IDE contains programs of other authors, named in its list of licenses. The image is excluded from the project's MIT License. [GNU GPL 3.0](../../site/screenshots/licenses/GPL-3.0.txt), [Source of the Kaitai Web IDE](https://github.com/kaitai-io/kaitai_struct_webide), [List of licenses](https://github.com/kaitai-io/ide-kaitai-io.github.io/blob/5ae2a3a65c07134aa52ec2cb5e6e9385e7ff18aa/LICENSE-3RD-PARTY.txt).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/354.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51675652913/job/159738507405), [record with versions and SHA-256](verification/screenshot_20261224.json).

## Primary sources

- [https://doc.kaitai.io/user_guide.html](https://doc.kaitai.io/user_guide.html)
- [https://github.com/kaitai-io/kaitai_struct_compiler](https://github.com/kaitai-io/kaitai_struct_compiler)
- [https://doc.kaitai.io/lang_python.html](https://doc.kaitai.io/lang_python.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.ksy` | [greeting.ksy](greeting.ksy) verified |
