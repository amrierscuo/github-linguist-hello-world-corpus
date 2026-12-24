# #009 AL

## Verified on December 12, 2026

The Microsoft AL compiler 18.1 compiled the codeunit and the page against Business Central 25 symbols with no diagnostics. It first rejected the original app.json because its id was not a valid GUID, so the id was replaced; the AL sources are unchanged. AL Runner, an independent engine that runs AL without a Business Central server, ran two tests on BC 27.5: running the codeunit and opening the page each showed the exact message Hello, World!. A copy showing Hello World made both tests fail, and a copy with a missing semicolon was rejected by the compiler.

Run `alc /project:. /packagecachepath:<BC 25 symbols> /out:hello.app && al-runner test . <test app>`.

[Commands, toolchain, output and SHA-256](verification/native_20261212_al_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

The Business Central extension contains an original codeunit showing
`Hello, World!` and a Card page that calls it when opened.
`app.json` identifies the project and uses AL 14.0 runtime, compatible with
Business Central 25. The page and codeunit objects both have ID 50100;
they belong to different categories.

## Toolchain and commands

You need the Microsoft AL Language extension for Visual Studio Code, its
`alc.exe` compiler, Business Central 25 symbols and a compatible sandbox.
Open this folder in VS Code, configure the sandbox in `.vscode/launch.json`
and use **AL: Download Symbols**. Compile from the example folder,
with `alc.exe` in PATH:

```powershell
alc.exe /project:. /packagecachepath:.alpackages /out:hello.app
```

To publish only in your sandbox, use **AL: Publish without debugging**.
Open the **Corpus Hello** page from the search of the Business Central client,
or from the sandbox URL by adding `?page=50100` (or `&page=50100` if
the URL already contains parameters). The expected result is the `Hello, World!` dialog.

## Status

created; syntax and behavior **not verified**. AL compiler, symbol cache
and Business Central Sandbox are not available in the session. No access
or remote publication has been executed. See `verification.log`.

## Primary sources

- [Microsoft: codeunit object](https://learn.microsoft.com/en-us/dynamics365/business-central/dev-itpro/developer/devenv-codeunit-object)
- [Microsoft: Message](https://learn.microsoft.com/en-us/dynamics365/business-central/dev-itpro/developer/methods-auto/dialog/dialog-message-method)
- [Microsoft: manifest and launch.json](https://learn.microsoft.com/en-us/dynamics365/business-central/dev-itpro/developer/devenv-json-files)
- [Microsoft: AL runtime versions](https://learn.microsoft.com/en-us/dynamics365/business-central/dev-itpro/developer/devenv-choosing-runtime)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.al` | [Hello.Codeunit.al](Hello.Codeunit.al), [Hello.Page.al](Hello.Page.al) Syntax and behavior verified

</details>
