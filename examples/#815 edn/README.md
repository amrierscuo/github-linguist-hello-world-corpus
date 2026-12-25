# #815 edn

## Verification status

Syntax and behavior: **verified** on December 24, 2026 with Clojure 1.12.0.

## Official run on December 24, 2026

edn is the data format of Clojure. Clojure's own edn reader read the unchanged file:

```text
$ clojure.main -e '(clojure.edn/read-string (slurp "hello.edn"))'
{:greeting "Hello, World!", :language :edn}
```

A copy without the closing brace was refused: EOF while reading. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726783156) and [commands, output and SHA-256](verification/native_20261224_official.json).

## Reference run on October 8, 2026 (unofficial, not counted)

edn-format 0.8.0, an independent Python parser, read the same map. [Evidence](verification/result.json).

<details>
<summary>Earlier instructions and evidence</summary>

Read an EDN map with a keyword and a greeting string.

## Toolchain

CPython3.13.9; edn-format0.8.0

## Procedure

pip install edn-format; python verify.py

## Expected result

Hello, World!

## Status

syntax and behavior verified.

Authentic community EDN parser; the checker reads real keywords and does not use a parser written for the corpus.

Real check 2026-10-08T13:38:34.791457+00:00: [log](verification/result.json).
The log includes SHA-256 of sources/checker, versions, commands, exit codes, stdout/stderr and the scope of the check.

## Primary sources

- [https://github.com/edn-format/edn](https://github.com/edn-format/edn)
- [https://github.com/swaroopch/edn_format](https://github.com/swaroopch/edn_format)

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.edn` | [hello.edn](hello.edn) verified |
