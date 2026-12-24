# #740 V

The original source compiles with V and prints `Hello, World!`.

Canonical type `programming`, language_id `603371597`.

## Toolchain and reproduction

Test performed with official compiler V 0.5.2 (commit `7647ce1`) and GCC 13.3.0 in Ubuntu 24.04 WSL2, x86_64 architecture.

From the example folder, with an output folder already created:

```sh
v -cc gcc -o build/hello hello.v
./build/hello
```

The compilation command ends with exit code 0. The native binary returns exactly `Hello, World!` followed by newline and ends with exit code 0.

## Status and evidence

syntax and behavior verified. The mere presence of a `.v` file does not determine this state: the V compiler has accepted the recorded bytes and the binary has been executed.

[Native log](verification/native.json) with actual commands, UTC timestamps, versions, stdout/stderr and SHA256 of source, toolchain and compiled product. Personal paths are replaced by `<corpus>`, `<work>` and `<workspace>`; the source bytes remain unchanged.

## Primary sources

- [V documentation](https://docs.vlang.io/)
- [Official V 0.5.2 release](https://github.com/vlang/v/releases/tag/0.5.2)

## Extension coverage

Each suffix maintains its own test; the pending variants do not inherit verifications.

| Extension | File and status |
| --- | --- |
| `.v` | [hello.v](hello.v) syntax and behavior verified |
