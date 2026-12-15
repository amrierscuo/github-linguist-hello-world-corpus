# #119 Clarion

Show `Hello, World!` in a Clarion message window.

Canonical type: `programming`; GitHub Linguist `language_id`: `59`.

## Source

[`hello.clw`](hello.clw) is the unchanged sample. Its Clarion directives and statements are indented because column one is reserved for labels.

## Toolchain and verification

The recommended native toolchain is Clarion for Windows by SoftVelocity. It was not available for this check. The unchanged source was instead translated by **Clarion2Java 1.5** (compiler 1.19, runtime 1.53, system runtime 1.11), an independent third-party implementation. The generated Java compiled with Microsoft OpenJDK 21.0.12.1.

The user-provided [dialog capture](verification/hello_dialog_user_capture.png) shows the expected title `Greeting`, text `Hello, World!`, and `OK` button. This verifies the displayed output through Clarion2Java, not compatibility with SoftVelocity Clarion. The Java run was still active when checked after the screenshot and was stopped by the runner, so natural process exit after dismissing the dialog remains unverified. Accordingly, syntax is verified and semantic verification remains pending.

The verification record includes the exact commands, tool versions, hashes, the discarded launch that selected a bundled sample instead of the generated class, and the initial manifest classpath failure. The downloaded LGPL-3.0 bundle and build products are not included in this repository.

## Expected result

A Windows dialog titled `Greeting` displays `Hello, World!` and an `OK` button. Closing the dialog should end the program.

## Sources

- [Clarion `PROGRAM` reference](https://www.clarion.help/doku.php?id=program_declare_a_program_.htm)
- [Clarion `MESSAGE` reference](https://clarion.help/doku.php?id=message_return_message_box_response_.htm)
- [SoftVelocity Clarion](https://www.softvelocity.com/clarion.html)
- [Clarion2Java project files](https://sourceforge.net/projects/clarion2java/files/)

## Extension coverage

| Extension | File | Status |
| --- | --- | --- |
| `.clw` | [`hello.clw`](hello.clw) | Syntax verified; semantics pending natural-exit confirmation |
