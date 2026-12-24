# #086 C-ObjDump

Keep an authentic C-ObjDump disassembly of the C program that prints Hello, World!, including the C lines and the instructions of main.

## Toolchain

gcc (Ubuntu 13.3.0-6ubuntu2~24.04.1) 13.3.0 / GNU objdump (GNU Binutils for Ubuntu) 2.42

## Commands and procedure

Regeneration with the ELF toolchain x86_64 Linux/WSL:

```sh
mkdir -p build
gcc -std=c11 -Wall -Wextra -Werror -g -O0 -fno-pie -no-pie -o build/hello hello.c
objdump --version
objdump -d -S build/hello > build/hello.c-objdump
./build/hello
```

The delivered listing is evidence produced by the tool.
The compiler can change between toolchains; the main source and the
greeting remain recognizable. Source paths are normalized to
publish a readable artifact without references to the local machine.

## Expected result

Objdump exit 0; the text contains main, instructions and the source puts( "Hello, World!")); the C program prints the greeting, exit 0.

## Status

syntax and behavior verified.

objdump produces hello.c-objdump. Absolute source paths are normalized to <corpus>; the format and instructions are unchanged from the tool output. The listing is a data format. The execution check covers the corresponding C ELF binary, retained only in work.

Actual verification of 2026-10-08T11:33:36.476099+00:00 on WSL Ubuntu 24.04.3 x86_64: [log](verification/result.json).
The log includes the SHA-256 hashes of the source and the checkers, versions, commands, exit codes, stdout, stderr and test limits.

## Primary sources

- [https://sourceware.org/binutils/docs/binutils/objdump.html](https://sourceware.org/binutils/docs/binutils/objdump.html)
- [https://gcc.gnu.org/onlinedocs/gcc/Standards.html](https://gcc.gnu.org/onlinedocs/gcc/Standards.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.c-objdump` | [hello.c-objdump](hello.c-objdump) verified |
