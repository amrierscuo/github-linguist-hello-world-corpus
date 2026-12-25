# #017 ASP.NET

## Verification status

Syntax and behavior: **verified** on December 25, 2026 with Microsoft's ASP.NET compiler 4.8.9221.0.

## Official run on December 25, 2026

ASP.NET Web Forms belongs to Microsoft's .NET Framework, a part of Windows. Its compiler accepted the unchanged page, and its runtime answered the request:

```text
> powershell -NoProfile -File verify.ps1 -BuildDirectory <new-build-directory>
Microsoft (R) ASP.NET Compilation Tool version 4.8.9221.0
CLR: 4.0.30319.42000
System.Web: 4.0.0.0
Rendered: Hello World
PASS: ASP.NET compiled and executed hello.aspx
```

A page without a closing quote was refused: error CS1010: Newline in constant. A page with another greeting was refused too. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51840617014/job/160270287766) and [commands, output and SHA-256](verification/native_20261225_official.json).

Limits:

- The messages of `verify.ps1` were Italian. They were translated into English on this day; `hello.aspx` and `VerifyHost.cs` did not change.
- The page ran inside `VerifyHost.exe`. No web server was started and no network port was opened.

## Earlier run on October 8, 2026

The same compiler version on Windows 11 gave the same result. [Evidence](verification.log).

<details>
<summary>Earlier instructions and evidence</summary>

`hello.aspx` is a **ASP.NET Web Forms** page with a C# expression performed
on the server, which produces `Hello World` as `text/plain` content.

Toolchain verified: Windows x64, .NET Framework **4.8**, `aspnet_compiler`
**4.8.9221.0**, CLR **4.0.30319.42000**, assembly `System.Web` **4.0.0.0**.
From the example directory:

```powershell
powershell -NoProfile -File .\verify.ps1 -BuildDirectory C:\temp\aspnet-check
```

The build folder must be new. The script copies the page there, compiles the
`VerifyHost.cs` support file and uses the ASP.NET compiler of the Framework:

```powershell
aspnet_compiler -v / -p C:\temp\aspnet-check\site C:\temp\aspnet-check\precompiled
```

Then `VerifyHost.exe` creates an ASP.NET domain with `ApplicationHost`, sends
a request to `hello.aspx` using `HttpRuntime` and compares the complete response
(with initial/final spaces removed) with `Hello World`. Expected result:

```text
Rendered: Hello World
PASS: ASP.NET compiled and executed hello.aspx
```

syntax and behavior verified: **yes**, see `verification.log`.
The verification exercises the Web Forms runtime without opening network ports.
To reproduce it you need .NET Framework for Windows with ASP.NET components;
the ASP.NET Core runtime/SDK alone does not support these pages.

Primary references: [Web Forms, Microsoft](https://learn.microsoft.com/en-us/aspnet/web-forms/what-is-web-forms),
[ASP.NET compiler](https://learn.microsoft.com/en-us/aspnet/web-forms/overview/moving-to-aspnet-20/configuration-and-instrumentation)
and [ApplicationHost](https://learn.microsoft.com/en-us/dotnet/api/system.web.hosting.applicationhost?view=netframework-4.8.1).

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.asax` | [Global.asax](variants/ext-asax-2e61736178/Global.asax) created; verification pending |
| `.ascx` | [hello.ascx](variants/ext-ascx-2e61736378/hello.ascx) created; verification pending |
| `.ashx` | [hello.ashx](variants/ext-ashx-2e61736878/hello.ashx) created; verification pending |
| `.asmx` | [hello.asmx](variants/ext-asmx-2e61736d78/hello.asmx) created; verification pending |
| `.aspx` | [hello.aspx](hello.aspx), [host.aspx](variants/ext-ascx-2e61736378/host.aspx) created; verification pending |
| `.axd` | [hello.axd](variants/ext-axd-2e617864/hello.axd) created; verification pending |
