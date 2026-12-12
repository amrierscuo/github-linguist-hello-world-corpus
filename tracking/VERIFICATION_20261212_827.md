# Verification of 827 main examples on December 12, 2026

This batch recorded one new syntax and behavior check. The corpus contains 827 main examples with verified syntax and 827 with verified behavior, out of 836.

The repository owner requested the RemObjects Elements trial with their e-mail address and approved its installation. Open the record for the exact inputs, toolchain, observed results and verification scope.

See the [previous checkpoint](VERIFICATION_20261212_826.md) for earlier checks.

- **#514 Oxygene**. RemObjects Elements 14.0 built the project for .NET 10, and the program printed exactly Hello, World!. Elements and the Linguist sample both treat `.oxygene` as an Oxygene project file, so `Hello.oxygene` is now the MSBuild project and the unchanged source moved to `Hello.pas`. The same evidence covers `.oxygene`. [Evidence](../examples/%23514%20Oxygene/verification/native_20261212_elements_main.json).

965 of 1,749 language and extension pairs now have verified behavior.
