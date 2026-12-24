# #171 Dune

Read a Dune project and build the hello alias that runs echo of the greeting.

## Toolchain

Dune 3.14.0; OCaml 4.14.1

## Commands and procedure

dune --version; ocamlc -version; dune build --display quiet @hello

## Expected result

Build exit 0; the echo action writes Hello, World! plus newline.

## Status

syntax and behavior verified.

dune-project is the canonical name recognized by Linguist; dune contains the supporting rule. Even an echo-only rule requires from Dune a real OCaml context. Build and local dependencies remain under work during verification.

Actual verification of 2026-10-08T12:01:45.272622+00:00 on WSL Ubuntu 24.04.3 x86_64: [log](verification/result.json).
Hashes of sources/checker, actual versions and commands, exit codes, stdout/stderr and test limits are in the log.

## Primary sources and format reference

- [https://dune.readthedocs.io/en/stable/reference/dune-project/index.html](https://dune.readthedocs.io/en/stable/reference/dune-project/index.html)
- [https://dune.readthedocs.io/en/stable/reference/dune/rule.html](https://dune.readthedocs.io/en/stable/reference/dune/rule.html)
- [https://dune.readthedocs.io/en/stable/reference/actions/echo.html](https://dune.readthedocs.io/en/stable/reference/actions/echo.html)
