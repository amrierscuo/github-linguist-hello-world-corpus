# Verification of 825 main examples on December 12, 2026

This batch recorded one new behavior check. The corpus contains 826 main examples with verified syntax and 825 with verified behavior, out of 836.

The AL compiler depends on .NET. The repository owner explicitly allowed an isolated .NET runtime for this entry only; it was removed after the check. Open the record for the exact inputs, toolchain, observed results and verification scope.

See the [previous checkpoint](VERIFICATION_20261212_824.md) for earlier checks.

- **#009 AL**. The Microsoft AL compiler 18.1 compiled the codeunit and page against Business Central 25 symbols after the invalid app.json id was replaced. AL Runner, an independent engine, ran two tests on BC 27.5 artifacts: the codeunit and the page each showed Hello, World!. The same evidence covers `.al`. [Evidence](../examples/%23009%20AL/verification/native_20261212_al_main.json).

963 of 1,749 language and extension pairs now have verified behavior.
