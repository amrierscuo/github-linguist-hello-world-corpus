# Verification of 829 main examples on December 12, 2026

This batch recorded one new syntax and behavior check. The corpus contains 829 main examples with verified syntax and 829 with verified behavior, out of 836.

The repository owner installed the Autodesk 3ds Max 2027 trial with their Autodesk account. Open the record for the exact inputs, toolchain, observed results and verification scope.

See the [previous checkpoint](VERIFICATION_20261212_828.md) for earlier checks.

- **#408 MAXScript**. 3ds Max 2027 ran the exact `hello.ms` through `fileIn` and wrote exactly Hello, World! and CR LF to a Listener log, then exited with code 0. The `.mcr` variant was evaluated and its `CorpusGreeting` macro run with `macros.run`, with the same output. A script with an unterminated string raised a syntax error. The evidence covers behavior for `.ms` and `.mcr`. [Evidence](../examples/%23408%20MAXScript/verification/native_20261212_3dsmax_main.json).

969 of 1,749 language and extension pairs now have verified behavior.
