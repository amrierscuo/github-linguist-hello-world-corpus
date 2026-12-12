# Verification of 824 main examples on December 12, 2026

This batch recorded six new behavior checks. The corpus contains 825 main examples with verified syntax and 824 with verified behavior, out of 836.

These six toolchains depend on .NET. The repository owner explicitly allowed an isolated .NET runtime for these entries only; each runtime was removed after its check. Programs with windows ran on a separate invisible Windows desktop or as a dedicated server. Open a record for the exact inputs, toolchain, observed results and verification scope.

See the [previous checkpoint](VERIFICATION_20261212_818.md) for earlier checks.

- **#075 Boo**. Boo 2.0.9.5 booi ran the original hello.boo and printed Hello, World! with exit code 0. The same evidence covers `.boo`. [Evidence](../examples/%23075%20Boo/verification/native_20261212_net_main.json).
- **#464 Nemerle**. Nemerle ncc 1.2.0.547 compiled the original Hello.n; Hello.exe printed Hello, World! with exit code 0. The same evidence covers `.n`. [Evidence](../examples/%23464%20Nemerle/verification/native_20261212_net_main.json).
- **#584 RAScript**. RATools 1.17.4 rascript-cli compiled the original hello.rascript into a Rich Presence script with Display: and Hello, World!. The same evidence covers `.rascript`. [Evidence](../examples/%23584%20RAScript/verification/native_20261212_net_main.json).
- **#736 Uno**. Uno 2.9.3 built the original Hello.uno for the dotnet target; the application logged Hello, World!. The same evidence covers `.uno`. [Evidence](../examples/%23736%20Uno/verification/native_20261212_net_main.json).
- **#051 B4X**. B4JBuilder 10.70 compiled a non-UI project with the original Main.bas; the jar printed Hello, World! with exit code 0. The same evidence covers `.bas`. [Evidence](../examples/%23051%20B4X/verification/native_20261212_net_main.json).
- **#737 UnrealScript**. UDK February 2015 compiled the original Hello.uc; a dedicated server spawned the actor and logged ScriptLog: Hello, World!. The same evidence covers `.uc`. [Evidence](../examples/%23737%20UnrealScript/verification/native_20261212_net_main.json).

962 of 1,749 language and extension pairs now have verified behavior.
