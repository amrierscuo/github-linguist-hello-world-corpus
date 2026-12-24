# #109 Cap'n Proto

Parse a Cap’n Proto schema, create Greeting with the default value and preserve it through a serialization/read cycle.

Canonical type: `programming`; `language_id`: `52`.

Suggested toolchain: Python 3 and pycapnp (bindings to the C++ Cap’n Proto parser/runtime).

From the example folder, depending on the PATH:

```sh
python verify.py
```

Expected result: default and round-trip both equal to `Hello, World!`; greeting printed and exit code 0.

The schema identifier was randomly generated with the high bit set. The check uses the native parser via pycapnp, not a parser built for the corpus.

Recorded status: syntax verified; behavior verified. Toolchain proven: Python 3.13.9 + pycapnp 2.2.4 (native Cap’n Proto parser/runtime ). See [log](verification/verification.log).

Primary sources or original references of the project:

- [Cap’n Proto — schema language](https://capnproto.org/language.html)
- [pycapnp — reading and writing](https://capnproto.github.io/pycapnp/quickstart.html)

Reproducible dependencies in a dedicated work folder:

```sh
python -m pip install pycapnp==2.2.4
```

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.capnp` | [hello.capnp](hello.capnp) verified |
