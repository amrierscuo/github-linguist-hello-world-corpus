# #121 Classic ASP

## Verified on December 18, 2026 with IIS Express and Classic ASP

Microsoft IIS 10.0 Express 10.0.2002 with Classic ASP (asp.dll 10.0.20002.61132) served the unchanged `hello.asp` from a local IIS Express site bound to http://localhost:18080 on Windows 11. GET /hello.asp returned HTTP 200 with Content-Type `text/plain; Charset=utf-8` and the greeting Hello, World!. IIS Express was installed from Microsoft's signed MSI for this run and uninstalled afterwards. [Evidence](verification/native_20261218_iis_express_classic_asp.json).

## Earlier run on November 18, 2026 (cscript.exe with a Response fixture, unofficial, superseded)

The original embedded VBScript ran in the Microsoft script host using a standalone Classic ASP Response fixture. A private HTTP request returned status 200, the original content type and charset, and the exact greeting.

Run `cscript.exe //B //Nologo program.vbs; request /hello.asp from the local Response fixture`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Classic ASP`, type `programming`, `language_id: 8`.

Serve a Classic ASP page in VBScript and write Hello, World! in the body of the text/plain HTTP response.

## Toolchain and reproduction

Required native toolchain unavailable or not configured, unavailable version / not verified. Test environment: **Windows x64**.

It requires IIS with the Classic ASP feature and the VBScript engine. Use a dedicated local site. cscript.exe exists, but does not provide the ASP Response object and does not demonstrate the validity of the page.

Command/procedure from the example directory, except the build directory explicitly indicated:

```text
Local IIS with ASP enabled: publish hello.asp in the test site; curl http://localhost:<port>/hello.asp
```

Expected result: HTTP 200; body containing exactly the greeting Hello, World!, possibly with an end-of-page newline.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

Language=VBScript, Option Explicit, ContentType and string concatenation are original ASP source. The test records the availability of the VBScript host; a real IIS request is missing, so both flags remain false.

Remaining requirements:

- Classic ASP requires IIS ASP request context; cscript/WScript VBScript alone does not provide Response.

Actual log: [native.json](verification/native.json), with commands, exit codes, stdout/stderr,
toolchain versions and SHA-256 values for the artifacts. The `path_normalization` property documents
local path replacements. `<corpus>` identifies the related files included in the
final corpus, which were first verified in the staging directory.
The sources remain those identified by checksums. Availability checks of the
tools alone do not attest parsing or execution.
Dependencies and products stay in the work directory and are not included in the corpus.

## Primary sources

- [https://learn.microsoft.com/en-us/previous-versions/iis/6.0-sdk/ms524741(v=vs.90)](https://learn.microsoft.com/en-us/previous-versions/iis/6.0-sdk/ms524741(v=vs.90))
- [https://learn.microsoft.com/en-us/previous-versions/iis/6.0-sdk/ms525585(v=vs.90)](https://learn.microsoft.com/en-us/previous-versions/iis/6.0-sdk/ms525585(v=vs.90))
- [https://learn.microsoft.com/en-us/iis/configuration/system.webserver/asp/](https://learn.microsoft.com/en-us/iis/configuration/system.webserver/asp/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.asp` | [hello.asp](hello.asp) Syntax and behavior verified |

</details>
