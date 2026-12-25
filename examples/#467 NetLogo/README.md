# #467 NetLogo

## Verified on November 18, 2026

NetLogo’s loader required viewport and default shape metadata. The repaired file preserves the original greet procedure, and the actual headless runtime executed it and printed the exact greeting.

Run `java -cp <NetLogo jars> RunNetLogo.java hello.nlogo`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

[Prior attempt](verification/native_20261118_prior_attempt.json).

## Screenshot

![Screenshot of the NetLogo sample](verification/screenshot_20261224.png)

Complete window of NetLogo 6.4.0, enlarged with its Zoom menu. The greeting is in the Command Center at the bottom. The recorded test ran the same version without a window.

NetLogo, © 1999-2023 Uri Wilensky, GNU GPL 2.0 or later. The image is under the same license. Its authors ask for this citation: Wilensky, U. (1999). NetLogo. http://ccl.northwestern.edu/netlogo/. Center for Connected Learning and Computer-Based Modeling, Northwestern University, Evanston, IL. The image is excluded from the project's MIT License. [GNU GPL 2.0](../../site/screenshots/licenses/GPL-2.0.txt), [Source of NetLogo 6.4.0](https://github.com/NetLogo/NetLogo/tree/6.4.0).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/467.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726784321), [record with versions and SHA-256](verification/screenshot_20261224.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry and order from reference/languages.yml. The source and fixtures are original.

## Goal

Run the greet procedure of a NetLogo model and print Hello, World!.

The procedure uses word and print; the .nlogo sections include code, info, version and an original BehaviorSpace experiment. The goal is the output of the procedure, not the informational text of the model.

## Toolchain and reproduction

NetLogo6.4.0 or compatible version; not prepared

Commands from the example folder; use tools installed in PATH and a temporary copy for build/output. The test dependencies are isolated in work.

```text
Open hello.nlogo in NetLogo and invoke greet.
```

## Expected result and status

Model console contains Hello, World!.

Artifact created: yes. syntax verified: no. behavior verified: no.

Documented source; no original parser/compiler/runtime was run for this item.

Blockers: NetLogo loader/compiler/runtime not set up; model not opened.

## Primary sources

- https://docs.netlogo.org/dict/print.html
- https://raw.githubusercontent.com/NetLogo/models/6.4.0/Sample%20Models/Biology/Wolf%20Sheep%20Predation.nlogo

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.nlogo` | [hello.nlogo](hello.nlogo) Syntax and behavior verified |

</details>
