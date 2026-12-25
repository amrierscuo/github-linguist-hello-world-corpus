# #066 Bikeshed

Generate an HTML specification with a Greeting section containing Hello, World!.

## Reproduction

Bikeshed 7.1.3 and Python 3.13.9. Install Bikeshed in an isolated Python environment, as in the [official manual](https://speced.github.io/bikeshed/).

```sh
bikeshed --die-on=everything spec hello.bs hello.html
```

The document uses the general `Status: DREAM` value without `Group`. The generator must finish without errors or warnings. In the generated HTML, `#greeting` identifies the Greeting heading and the next paragraph contains exactly Hello, World!.

## Try

syntax and behavior verified 2026-10-08T23:35:51.294764+00:00: [native log](verification/finish_native.json), commands, versions, SHA-256 and values extracted from the real HTML output. The generated output and dependencies remain outside the corpus.

## Screenshot

![Screenshot of the Bikeshed sample](verification/screenshot_20261224.png)

Part of the page that Bikeshed 7.1.3 made from the sample, shown in Google Chrome. The head of the page and the sections after the greeting were left out. The recorded test ran on Windows.

Bikeshed is released under CC0 1.0. The page is not a W3C document. The image is excluded from the project's MIT License. [Bikeshed](https://speced.github.io/bikeshed/), [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/066.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726784090), [record with versions and SHA-256](verification/screenshot_20261224.json).

## Primary sources

- [Bikeshed manual](https://speced.github.io/bikeshed/)
- [Bikeshed repository](https://github.com/speced/bikeshed)

## Extension coverage

Suffix checks are recorded separately.

| Extension | File and status |
| --- | --- |
| `.bs` | [hello.bs](hello.bs) syntax and behavior verified |
