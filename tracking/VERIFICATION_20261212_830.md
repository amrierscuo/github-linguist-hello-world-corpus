# Verification of 830 main examples on December 12, 2026

This batch recorded one new syntax and behavior check. The corpus contains 830 main examples with verified syntax and 830 with verified behavior, out of 836.

The repository owner approved downloading the official kOS release. Open the record for the exact inputs, toolchain, harness source, observed results and verification scope.

See the [previous checkpoint](VERIFICATION_20261212_829.md) for earlier checks.

- **#356 KerboScript**. The KerboScript compiler and CPU in `kOS.Safe.dll` from kOS 1.6.0.1 ran the exact `hello.ks` outside Kerbal Space Program, through a console port of the project's own integration-test harness. The terminal buffer held exactly Hello, World!; a changed name printed Hello, Kerbin! and a missing final period raised a parse error. The game itself was not used. [Evidence](../examples/%23356%20KerboScript/verification/native_20261212_kos_safe_main.json).

970 of 1,749 language and extension pairs now have verified behavior.
