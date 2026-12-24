# #088 C3

Print exactly Hello, World! followed by newline with std::io in C3.

## Toolchain

C3 0.8.4 / LLVM 22.1.8 (Windows)

## Commands and procedure

With the official C3 0.8.4 distribution, from the example folder:

```text
c3c --version
c3c compile hello.c3 -o hello
hello.exe
```

On Linux/macOS the last command is `./hello`. To keep derived files separate,
the test compiled a copy of the source in a work folder and
recorded the hash of the delivered original source.

## Expected result

Compiler and linker exit 0; executable exit 0 and stdout Hello, World! plus newline.

## Status

syntax and behavior verified.

Compilation, linking and execution actually performed with the official portable Windows C3 compiler.

Actual verification of 2026-10-08T11:34:07.737503+00:00 on Windows x64: [log](verification/result.json).
The log includes the SHA-256 hashes of the source and the checkers, versions, commands, exit codes, stdout, stderr and test limits.

## Primary sources

- [https://c3-lang.org/getting-started/hello-world/](https://c3-lang.org/getting-started/hello-world/)
- [https://github.com/c3lang/c3c/releases/tag/v0.8.4](https://github.com/c3lang/c3c/releases/tag/v0.8.4)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.c3` | [hello.c3](hello.c3) verified |
