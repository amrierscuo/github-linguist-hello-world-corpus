# #498 Opal

## Verification status

Syntax and behavior: **verified** on December 25, 2026 with Opal 1.8.3.

## Official run on December 25, 2026

Opal is a compiler from Ruby to JavaScript. Its own command compiled the unchanged file and ran the result in Node.js:

```text
$ opal hello.opal
Hello, World!
```

Opal refused the former version of the sample with a NoMethodError: there is no method alert. It also refused a copy without the closing quote: unterminated string meets end of file. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51847328682/job/160291895938) and [commands, output and SHA-256](verification/native_20261225_official.json).

Limits:

- The sample was corrected on this day. It called `alert`, which Opal alone does not have. The check of November 19 had added that function itself.
- Linguist's entry means this compiler: it was [proposed in 2014](https://github.com/github-linguist/linguist/pull/1475) with the projects of Opal as examples. OPAL, a language of the Technical University of Berlin, is a different one.

## Earlier run on November 19, 2026 (not counted)

The same compiler ran the former version of the sample, with an `alert` function that the check had added. [Evidence](verification/native_20261119_wave800_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Show the greeting with alert in the .opal dialect of the baseline.

## Toolchain

Opal runtime compatible with StoneCypher/DeepakChopra_Opal

## Procedure

Load hello.opal in the runtime compatible with the upstream sample; record the compiler and actual procedure.

## Expected result

Alert window with Hello, World!.

## Status

Syntax and behavior verification pending.

The choice of alert and -- comments follows the Linguist/upstream sample; it is not replaced with the Ruby Opal language or with the distinct algebraic OPAL.

Remaining requirements:
- The historical runtime/compiler for the .opal dialect has not been identified and set up.

## Primary sources

- [https://github.com/StoneCypher/DeepakChopra_Opal](https://github.com/StoneCypher/DeepakChopra_Opal)
- [https://github.com/github-linguist/linguist/blob/main/samples/Opal/DeepakChopra.opal](https://github.com/github-linguist/linguist/blob/main/samples/Opal/DeepakChopra.opal)

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.opal` | [hello.opal](hello.opal) verified |
