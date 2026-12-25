# #720 Textile

## Verification status

Syntax and behavior: **verified** on December 24, 2026 with PHP-Textile 4.1.20.

## Official run on December 24, 2026

PHP-Textile continues the original program by Dean Allen, who created the format:

```text
$ php -r '…(new \Netcarver\Textile\Parser())->parse(…)' hello.textile
<p>Hello, <strong>World</strong>!</p>
```

Every text is valid Textile, so no copy can be refused. A copy without the asterisks had no bold text. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726783156) and [commands, output and SHA-256](verification/native_20261224_official.json).

## Reference run on October 8, 2026 (unofficial, not counted)

python-textile 4.0.4, an independent Python version, gave the same HTML. [Evidence](verification/toolchain.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry and order from reference/languages.yml. The source and fixtures are original.

## Goal

Render Textile and read Hello, World! from the HTML markup.

The authentic Textile renderer evaluates the paragraph and the bold text. HTMLParser reads the text from the result; it does not replace the Textile parser.

## Toolchain and reproduction

Original Python Textile4.0.4

Commands from the example folder; use tools installed in PATH and a temporary copy for build/output. The test dependencies are isolated in work.

```text
python verify.py
```

## Expected result and status

HTML <p>Hello, <strong>World</strong>!</p>, text Hello, World!.

Artifact created: yes. syntax verified: yes. behavior verified: yes.

The verification/toolchain.json log records SHA-256 of the sources, provenance and versions, actual commands, exit/stdout/stderr and test scope.

## Primary sources

- https://github.com/textile/python-textile

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.textile` | [hello.textile](hello.textile) verified |
