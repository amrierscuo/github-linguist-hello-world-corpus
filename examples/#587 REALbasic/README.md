# #587 REALbasic

## Verified on December 12, 2026

Xojo 2026r3.1 imported the original Greeting.rbbas module unchanged into a console project and compiled it. Project > Run executed the project in the IDE debugger; App.Run called Greeting.Message() and wrote the returned value as the exact line Hello, World! to greeting.txt. The Xojo.exe process had no .NET runtime module loaded during the check. On opening, Xojo warned that saving would drop items no longer supported; the project was not saved, and the module with its Message method was present and ran.

Run `Open CorpusConsoleProof587.xojo_project (App.xojo_code + original Greeting.rbbas) in Xojo 2026r3.1 signed in to a Xojo account, then Project > Run; App.Run writes Greeting.Message() to greeting.txt`.

[Commands, toolchain, output and SHA-256](verification/native_20261212_xojo_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Import an exported REALbasic module that returns greeting from Message.

Canonical type `programming`, language_id `310`.

Suggested toolchain: REALbasic/Xojo with import text project.

From the example directory:

```sh
Importare Greeting.rbbas e chiamare Greeting.Message in un progetto console di prova.
```

Expected result: filling out the form; Message returns Hello, World!.

The file is an exported form; the host application and the compiler are still open requirements.

Initial state: created; syntax and behavioral verification pending. Compiler REALbasic/Xojo and host project not available.

Sources:

- [Xojo text project format](https://documentation.xojo.com/topics/projects/version_control.html)
- [Xojo modules](https://documentation.xojo.com/topics/code_management/modules.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.rbbas` | [Greeting.rbbas](Greeting.rbbas) Syntax and behavior verified
| `.rbfrm` | [hello.rbfrm](variants/rbfrm-d996a914/hello.rbfrm) created; verification pending |
| `.rbmnu` | [hello.rbmnu](variants/rbmnu-7e96a970/hello.rbmnu) created; verification pending |
| `.rbres` | [ParseSocket.rbres](variants/rbres-d3a6499f/ParseSocket.rbres) third-party Real Studio file from ParseSocket (MIT); verification pending |
| `.rbtbar` | [hello.rbtbar](variants/rbtbar-bfa28cac/hello.rbtbar) created; verification pending |
| `.rbuistate` | [ParseSocket.rbuistate](variants/rbuistate-7b025da0/ParseSocket.rbuistate) third-party Real Studio file from ParseSocket (MIT); verification pending |

</details>
