# #805 ZenScript

## Verification status

Syntax and behavior: **verified** on December 25, 2026 with CraftTweaker 4.1.20.718 for Minecraft 1.12.2.

## Official run on December 25, 2026

CraftTweaker is the Minecraft mod that runs ZenScript files. Its own script loader took the unchanged file from the `scripts` folder and wrote this into its log:

```text
INFO: [crafttweaker | SIDE_SERVER]: Loading Script: {[0:crafttweaker]: hello.zs}
INFO: Hello, World!
```

CraftTweaker refused the former version of the sample: could not find println. It also refused a copy without the closing bracket: ) expected. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51847866975/job/160293575225) and [commands, output and SHA-256](verification/native_20261225_official.json).

Limits:

- Minecraft was not started. A small program of this project called the loader in the same way as the mod does, and added nothing to the script.
- The sample was corrected on this day. It called `println`, which CraftTweaker for Minecraft 1.12 does not have. The check of November 19 had added that function itself.

## Earlier run on November 19, 2026 (not counted)

The ZenScript compiler ran the former version of the sample, with a `println` function that the check had added. [Evidence](verification/native_20261119_wave756_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Load the ZenScript greeting script into CraftTweaker.

## Toolchain

Compatible CraftTweaker ZenScript

## Procedure

Insert hello.zs into the scripts folder of the test Minecraft/CraftTweaker profile; reload and read the log.

## Expected result

Hello, World!

## Status

Syntax and behavior verification pending.

The sample chooses CraftTweaker1.12 ZenScript with println; no recipe or external content is modified.

Remaining requirements:
- CraftTweaker/Minecraft runtime unavailable; ZenScript version to be recorded.

## Primary sources

- [https://docs.blamejared.com/1.12/en/Getting_Started/](https://docs.blamejared.com/1.12/en/Getting_Started/)

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.zs` | [hello.zs](hello.zs) verified |
