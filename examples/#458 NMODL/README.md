# #458 NMODL

Canonical entry `NMODL`, type `programming`, `language_id: 136456478`.

## Goal

Compile and load an NMODL mechanism that prints the greeting during `INITIAL`, executed by `finitialize` in NEURON.

## Toolchain and reproduction

Genuine test with NEURON 9.0.1, CPython 3.12.3 and GCC 13.3.0 on Ubuntu 24.04 WSL2 x86_64. The runtime comes from the official NEURON Linux wheel; compiler and development headers must be available.

Copy `greeting.mod` and `check.hoc` into a temporary directory. After installing NEURON in the chosen Python and making `nrnivmodl` and `nrniv` available in PATH:

```sh
nrnivmodl greeting.mod
nrniv -nogui check.hoc
```

`nrnivmodl` translates the source into C++, compiles the mechanism and creates `x86_64/libnrnmech.so`. `nrniv` loads the library from the current directory. `check.hoc` creates a `soma` section, performs `insert greeting` and calls `finitialize(-65)`.

## Expected result and status

Running `INITIAL` prints one line `Hello, World!`. The HOC console also shows the return value `1` of `finitialize`; the banner and the list of loaded mechanisms are on stderr.

Artifact created: yes. syntax verified: yes. behavior verified: yes.

Translation, compilation and linking finish with exit code 0. The NEURON process loads `greeting.mod`, inserts it into the section and produces the greeting only once during initialization. The previous test with `nocmodl` 8.2.2 remains in [verification/native.json](verification/native.json). The new complete test is [verification/runtime.json](verification/runtime.json), with versions, commands, output, relevant environment and SHA-256 of the sources and of the compiled library. The original sources have not changed.

The compilation log keeps a `make` warning about the clock skew of the mounted filesystem, equal to 0.013 seconds. Linking, loading and running the mechanism were successful.

## Primary sources

- [NMODL language and INITIAL](https://www.neuronsimulator.org/en/latest/nmodl/language/nmodl.html#initial)
- [Official installation and compilation of MOD files](https://www.neuronsimulator.org/en/latest/install/install_instructions.html)
- [NEURON 9.0.1 distribution](https://pypi.org/project/neuron/9.0.1/)
- [Original documentation of the example](https://www.neuronsimulator.org/en/latest/nmodl/NMODL_language.html)

## Extension coverage

Each suffix maintains its own test; the pending variants do not inherit verifications.

| Extension | File and status |
| --- | --- |
| `.mod` | [greeting.mod](greeting.mod) syntax and behavior verified |
