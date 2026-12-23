# #042 Astro

Original canonical entry and order from reference/languages.yml.

Calculate greeting in the frontmatter Astro and render a HTML document with h1 Hello, World!.

## Toolchain and reproduction

Astro 5.14.1; Node.js 22.20.0. Test performed on Windows x64.

From the example folder, install isolated dependencies and check:

```text
npm --prefix .tools install --save-exact astro@5.14.1
node verify.mjs .tools src/pages/index.astro
```

## Status and evidence

Artifact created; syntax verified; behavior verified.

The official Astro builder compiles and renders the original source. The frontmatter calculates the greeting and the HTML product file contains the expected h1 title. The old incompatible container is replaced with the normal static build.

Expected result: Hello, World!; for Astro is the content of a h1 in the HTML document.

Real log: [verification/native.json](verification/native.json) with commands, versions, exit code, stdout/stderr and SHA-256. No access to cloud services or remote databases.

## Primary sources

- [https://docs.astro.build/en/reference/cli-reference/](https://docs.astro.build/en/reference/cli-reference/)
- [https://docs.astro.build/en/basics/astro-components/](https://docs.astro.build/en/basics/astro-components/)

## Extension coverage

Suffix checks are recorded separately.

| Extension | File and status |
| --- | --- |
| `.astro` | [index.astro](src/pages/index.astro) syntax and behavior verified |
