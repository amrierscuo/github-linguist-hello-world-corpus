# Verification of 816 main examples on December 3, 2026

This batch recorded one new behavior check. The corpus contains 817 main examples with verified syntax and 816 with verified behavior, out of 836.

Tools ran from the terminal or in isolated headless environments. This batch used no .NET or Mono toolchain. Open a record for the exact inputs, toolchain, observed results and verification scope.

See the [previous checkpoint](VERIFICATION_20261123_815.md) for earlier checks.

- **#302 IGOR Pro**. Igor Pro loaded the original hello.ipf as a global procedure and compiled it for execution. The separate test procedure called HelloWorld() and read the resulting Hello, World! line back from the Igor History area. The application exited successfully within an offline virtual display. The same evidence covers `.ipf`. [Evidence](../examples/%23302%20IGOR%20Pro/verification/native_20261203_wave800_main.json).

954 of 1,749 language and extension pairs now have verified behavior.
