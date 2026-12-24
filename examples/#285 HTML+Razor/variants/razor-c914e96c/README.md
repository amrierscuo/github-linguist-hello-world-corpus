# 0285: HTML+Razor: `.razor`

## Recorded verification

**Syntax and behavior verified** on November 4, 2026. The ASP.NET Core MVC view engine rendered the original view, and Blazor HtmlRenderer rendered the original component. Each produced <p>Hello, World!</p> in memory. [Evidence](../../verification/native_20261104_html_razor_result.json).

Role: Blazor Razor component with markup and a C# field, distinct from the MVC .cshtml page.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: ASP.NET Core Razor with .NET SDK and host application; actual versions to be recorded. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
.NET SDK with Blazor: add Hello.razor to a project and render the component
```

Expected result: p element with Hello, World!

Earlier status (before this check): Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.

SHA-256 of variant files:

- `Hello.razor`: `7e37c225ae71b2b827243c4ace306420be08d7990f782e0d3b8ed74167b9d343`

Primary sources:

- https://learn.microsoft.com/en-us/aspnet/core/blazor/components/
- https://learn.microsoft.com/en-us/aspnet/core/mvc/views/razor?view=aspnetcore-10.0
