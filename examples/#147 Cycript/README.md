# #147 Cycript

## Verification status

Syntax and behavior: **verified** on December 27, 2026 with Cycript 0.9.594, the author's package for the Mac.

## Official run on December 27, 2026

Cycript's official package for the Mac ran the unchanged file on an Intel Mac:

```text
$ cycript hello.cy
Hello, World!
```

Cycript refused a copy without the closing quote: syntax error, invalid newline. The run was on a GitHub-hosted macOS 15 runner with an Intel processor. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/52119836674/job/161161956244), [check script](../../tools/official/147.mac.sh) and [commands, output and SHA-256](verification/native_20261227_official.json).

Limits:

- The package of 2016 asks for Python 2.7 and Ruby 2.0 inside macOS, and macOS 15 no longer has them. The check pointed the two programs of the package to Python 2.7.18 from python.org and to the Ruby 2.6 of macOS, and signed them again. Their code is unchanged.
- The package's own list of C functions already knows `puts`. The earlier check had to add it.

## Earlier run on November 22, 2026 (not counted)

A build of Cycript for Linux ran the file, with a copy of the function list where the check had declared `puts`. [Evidence](verification/native_20261122_wave800_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

The canonical entry and order come from the corpus's `reference/languages.yml`. Sources and fixtures are original; any dumps or bundles come from the stated tools.

## Goal

Use Cycript's C interoperability to pass the greeting to puts.

The source combines ECMAScript concatenation and the Cycript cast (typedef const char *). The puts call requires libc declarations available in the Cycript runtime. The file is to be verified in the original engine: Node.js does not interpret this FFI syntax.

## Toolchain and reproduction

Cycript with JavaScriptCore and libc binding, on a supported platform; actual version to be recorded

Commands in the example folder with the toolchain available in PATH. Use a temporary copy: databases, objects, audio and other test outputs do not belong in the corpus.

```text
cycript hello.cy
```

## Expected result and status

puts emits Hello, World! and newline.

Artifact created: yes. syntax verified: no. behavior verified: no.

The source is documented; no native parser/compiler/runtime has been run for this item.

Blockers: Cycript/JavaScriptCore with C binding not available in the current environment; parsing and FFI remain pending.

## Primary sources

- https://www.cycript.org/manual/
- https://www.cycript.org/

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.cy` | [hello.cy](hello.cy) Syntax and behavior verified |
