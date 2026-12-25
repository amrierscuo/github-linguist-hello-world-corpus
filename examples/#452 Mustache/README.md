# #452 Mustache

## Verification status

Syntax and behavior: **verified** on December 24, 2026 with mustache 1.1.2 (Ruby gem).

## Official run on December 24, 2026

Mustache began as this Ruby library. It filled in the unchanged template with the name World:

```text
$ ruby -e 'require "mustache"; print Mustache.render(File.read(ARGV[0]), name: "World")' hello.mustache
Hello, World!
```

A copy with one closing brace missing was refused: Unclosed tag. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726783156) and [commands, output and SHA-256](verification/native_20261224_official.json).

## Reference run on October 8, 2026 (unofficial, not counted)

Pystache 0.6.8, an independent Python version, gave the same text and also escaped HTML in the name. [Evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Mustache`, type `markup`, language_id `638334590`.

Render a parametric Mustache template and check the HTML escaping.

## Toolchain and reproduction

Existing Pystache Mustache compiler/renderer, 0.6.8. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Python and Pystache 0.6.8; isolated installation under work.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
python verify.py hello.mustache
```

Expected result: Hello, World! and PASS of the engine checks.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The real renderer produces the greeting and the <Reader> variant is escaped as expected; missing_tags strict.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://mustache.github.io/mustache.5.html](https://mustache.github.io/mustache.5.html)
- [https://pypi.org/project/pystache/](https://pypi.org/project/pystache/)

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.mustache` | [hello.mustache](hello.mustache) verified |
