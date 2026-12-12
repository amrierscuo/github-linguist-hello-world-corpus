# Verification of 818 main examples on December 12, 2026

This batch recorded two new behavior checks. The corpus contains 819 main examples with verified syntax and 818 with verified behavior, out of 836.

Both checks ran in the official Xojo 2026 Release 3.1 IDE for Windows x86-64. The Xojo.exe process loaded no .NET runtime module, and the batch used no Mono toolchain. Open a record for the exact inputs, toolchain, observed results and verification scope.

See the [previous checkpoint](VERIFICATION_20261203_816.md) for earlier checks.

- **#793 Xojo**. Xojo imported the original CorpusGreeting.xojo_code module into a console project and compiled it. Project > Run called CorpusGreeting.Greeting() and wrote the exact line Hello, World! to the output file. The same evidence covers `.xojo_code`. [Evidence](../examples/%23793%20Xojo/verification/native_20261212_xojo_main.json).
- **#587 REALbasic**. Xojo imported the original Greeting.rbbas module into a console project and compiled it. Project > Run called Greeting.Message() and wrote the exact line Hello, World! to the output file. The same evidence covers `.rbbas`. [Evidence](../examples/%23587%20REALbasic/verification/native_20261212_xojo_main.json).

956 of 1,749 language and extension pairs now have verified behavior.
