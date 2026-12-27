# #609 Redirect Rules

## Verification status

Syntax and behavior: **verified** on December 27, 2026 with Netlify's command line tool 27.33.0.

## Official run on December 27, 2026

Netlify's own development server served the folder of the sample on the computer of the check. It applied the rule and answered the path `/hello` with the greeting:

```text
$ curl -i http://localhost:8888/hello
HTTP/1.1 200 OK
Hello, World!
```

Without the rule the server answered 404. It also answered 404 with a rule that has no destination, and with a rule for another path. The run was on a GitHub-hosted Ubuntu 24.04 runner. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/52119836674/job/161161956327), [check script](../../tools/official/609.sh) and [commands, output and SHA-256](verification/native_20261227_official.json).

Limits:

- The site was not published on Netlify. The local server is the tool that Netlify gives for trying rules before publishing.

## Earlier run (parser only)

Netlify's redirect parser 16.1.1 read the rule, and a script, `verify.cjs`, compared its parts. No server answered. [Evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Redirect Rules`, type `data`, language_id `1020148948`.

Read a Netlify rule that rewrites the hello path to a local file with the greeting.

## Toolchain and reproduction

Official Netlify Redirect Parser, 16.1.1. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Official Netlify parser 16.1.1, Node 22.20.0.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
npm install --prefix .tools @netlify/redirect-parser@16.1.1; node verify.cjs .tools
```

Expected result: Hello, World! in the output or in the conforming data, according to the described scope.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

parseAllRedirects validates and normalizes _redirects; the helper checks from/to/status and the target data. Scope: parsing and local resolution, without deploy or HTTP serving.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://docs.netlify.com/manage/routing/redirects/overview/](https://docs.netlify.com/manage/routing/redirects/overview/)

</details>
