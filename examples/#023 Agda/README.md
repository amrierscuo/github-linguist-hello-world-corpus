# #023 Agda

## Latest recorded verification

**Syntax and behavior verified** on November 5, 2026.

Agda typechecked the unchanged main : IO declaration; its GHC backend compiled the FFI putLine implementation and the resulting executable printed exactly Hello, World!.

[Native commands, versions, outputs and SHA-256](verification/native_20261105_batch_main.json). [Earlier evidence](verification/environment.json).

## Extension results

- `.agda`: syntax and behavior verified.

<details>
<summary>Original instructions and earlier status</summary>

Canonical entry `Agda`, type `programming`, `language_id: 12`.
`Hello.agda` defines `main : IO ⊤` and invokes `putLine "Hello, World!"`.
The I/O postulate is connected to the GHC backend via the `FOREIGN` and
`COMPILE` pragmas; the `Text.unpack` conversion passes the Agda string to the Haskell `putStrLn`.

## Toolchain and reproduction

Required toolchain: **Agda with GHC backend** and **GHC** with the `text` package.
The documentation consulted is Agda 2.9.0; a working local version must
be installed and recorded before verification can be claimed. From the
Agda libraries, only `Agda.Builtin` modules are imported.
From the directory of this example:

```powershell
agda --version
ghc --version
agda Hello.agda
agda --compile Hello.agda
./Hello.exe
```

On Unix systems the generated executable is invoked as `./Hello`.
Expected result: typecheck and compilation without errors; execution with 0 code and
a row exactly `Hello, World!`.

## Status and evidence

Artifact created; syntax **pending**; behavior **pending**.
Missing requirement: `agda` and `ghc` executables are not available in PATH
of the tested environment. Reviewing the structure against the documentation
does not count as type checking. The postulate is an FFI boundary: only GHC
compilation checks the Haskell connection; Agda typecheck alone does not prove the I/O effect.

Log: [environment.json](verification/environment.json), which registers only
the availability of tools and SHA-256 of the source.
are normalized according to `path_normalization`; no language execution
is declared.

## Official sources

- [GHC backend, compilation and I/O example](https://agda.readthedocs.io/en/latest/tools/compilers.html).
- [FFI, pragmas and String mapping to Data.Text.Text](https://agda.readthedocs.io/en/latest/language/foreign-function-interface.html).

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.agda` | [Hello.agda](Hello.agda) syntax and behavior verified |

</details>
