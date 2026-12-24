# #138 Cpp-ObjDump

Canonical entry `Cpp-ObjDump`, type `data`, `language_id: 70`.

Produce an authentic GNU objdump dump of a C++ Hello World executable, keeping the main disassembly and the section bytes.

## Toolchain and reproduction

GNU G++ and GNU objdump genuine C++ ELF disassembly, GNU objdump ( GNU Binutils for Ubuntu) 2.42. Test environment: **Ubuntu 24.04 WSL2/Linux x86_64**.

GNU G++ 13.3.0 and Binutils objdump/strings 2.42 on Ubuntu 24.04 x86_64. hello.cpp is the source; hello.cppobjdump is the real output of the tool and is the canonical data entry. Run from the build directory with a short relative path name to avoid personal paths

Command/procedure from the example directory, except the build directory explicitly indicated:

```text
In an isolated build directory: g++ -std=c++17 -O0 <example>/hello.cpp -o hello; objdump -drwC -s hello > hello.cppobjdump; strings -a hello; ./hello
```

Expected result: x86_64 ELF dump with <main>: and .rodata section; strings finds Hello, World!; the executable exits 0 with the greeting.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

Cpp-ObjDump is a format of generated data. Positive syntax indicates native generation of the format; positive semantics ties the dump to the real compilation, the main symbol, the embedded string and the execution of the binary. The binary is not included in the corpus. Addresses and section order may differ with different compilers.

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

- [https://sourceware.org/binutils/docs/binutils/objdump.html](https://sourceware.org/binutils/docs/binutils/objdump.html)
- [https://sourceware.org/binutils/docs/binutils/strings.html](https://sourceware.org/binutils/docs/binutils/strings.html)
- [https://gcc.gnu.org/onlinedocs/gcc/Invoking-G_002b_002b.html](https://gcc.gnu.org/onlinedocs/gcc/Invoking-G_002b_002b.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.cppobjdump` | [hello.cppobjdump](hello.cppobjdump) verified |
| `.c++-objdump` | [hello.c++-objdump](variants/ext-c-objdump-2e632b2b2d6f626a64756d70/hello.c%2B%2B-objdump) created; verification pending |
| `.c++objdump` | [hello.c++objdump](variants/ext-c-objdump-2e632b2b6f626a64756d70/hello.c%2B%2Bobjdump) created; verification pending |
| `.cpp-objdump` | [hello.cpp-objdump](variants/ext-cpp-objdump-2e6370702d6f626a64756d70/hello.cpp-objdump) created; verification pending |
| `.cxx-objdump` | [hello.cxx-objdump](variants/ext-cxx-objdump-2e6378782d6f626a64756d70/hello.cxx-objdump) created; verification pending |
