# #632 SIP

Canonical entry and order from `reference/languages.yml`. Original source and fixtures.

## Goal

Generate and compile a Python binding for a C function that returns `Hello, World!`, then import the extension and call the function.

`hello.sip` contains the SIP description and the C body. The generated code, the object files and the compiled extension remain in the temporary directory of the test.

## Toolchain and reproduction

Authentic test with SIP 6.17.0, CPython 3.12.3, setuptools 84.0.0 and GCC 13.3.0 on Ubuntu 24.04 WSL2 x86_64.

Copy `hello.sip`, `pyproject.toml` and `verify_runtime.py` into a temporary directory. A C compiler and the Python development headers are needed. From the copy of the example, with SIP installed in the chosen Python:

```sh
python -m sipbuild.tools.build --build-dir build --verbose
PYTHONPATH=build/corpus_greeting/build/lib.linux-x86_64-cpython-312 python verify_runtime.py
```

The `PYTHONPATH` path here is the one produced in the CPython 3.12 test on Linux x86_64. For another interpreter or system use the directory containing the compiled `corpus_greeting` module, without copying the binary into the corpus.

## Expected result and status

`verify_runtime.py` imports the compiled extension, calls `corpus_greeting.corpus_greeting()`, and verifies the returned and printed value:

```text
Hello, World!
```

Artifact created: yes. syntax verified: yes. behavior verified: yes.

The generation of the wrappers, compilation, linking and import with the C call end with exit code 0. The previous test of generation alone is kept in [verification/toolchain.json](verification/toolchain.json). The new full test is [verification/runtime.json](verification/runtime.json), with versions, commands, relevant environment, output and SHA-256 of the sources and of the file actually imported.

## Primary sources

- [Module directive](https://python-sip.readthedocs.io/en/latest/directives.html#directive-Module)
- [SIP build tools](https://python-sip.readthedocs.io/en/stable/command_line_tools.html)
- [SIP 6.17.0 distribution](https://pypi.org/project/sip/6.17.0/)

## Extension coverage

Each suffix maintains its own test; the pending variants do not inherit verifications.

| Extension | File and status |
| --- | --- |
| `.sip` | [hello.sip](hello.sip) syntax and behavior verified |
