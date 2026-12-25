# #487 OMNeT++ NED

## Verified on November 18, 2026

The original definitions were used by the actual native OMNeT++ message generator and console simulator. The simulation produced the exact greeting.

Run `opp_makemake -f --deep -o hello; make MODE=release; ./hello -u Cmdenv -f omnetpp.ini --cmdenv-express-mode=false --cmdenv-log-level=info`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

## Screenshot

![Screenshot of the OMNeT++ NED sample](verification/screenshot_20261224.png)

Complete Qtenv window of OMNeT++ 6.5.0, with its timeline hidden. The network of the sample is at the top, and the greeting is in the log below it. The recorded test ran the same version without a window.

OMNeT++, © 1992-2017 Andras Varga and © 2006-2017 OpenSim Ltd., Academic Public License 1.1. The image is under the same license: it is free of charge, for noncommercial use only and without any warranty. Some toolbar icons: Material Icons by Google, Apache License 2.0. The image is excluded from the project's MIT License. [Academic Public License 1.1](../../site/screenshots/licenses/Academic-Public-License-1.1.txt), [Apache License 2.0](../../site/screenshots/licenses/Apache-2.0.txt), [Source of OMNeT++ 6.5.0](https://github.com/omnetpp/omnetpp/tree/omnetpp-6.5.0).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/487.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726784322), [record with versions and SHA-256](verification/screenshot_20261224.json).

<details>
<summary>Earlier instructions and evidence</summary>

Generate the message and start an OMNeT++ network that logs the greeting.

## Toolchain

Compatible OMNeT++ 6.2

## Procedure

opp_makemake -f --deep -o hello; make; ./hello -u Cmdenv -f omnetpp.ini

## Expected result

Hello, World!

## Status

Syntax and behavior verification pending.

The package includes MSG/NED, C++ module and original configuration; the goal uses the generated field of the message.

Remaining requirements:
- opp_msgtool, the NED compiler and the OMNeT++ libraries and runtime are not set up.

## Primary sources

- [https://doc.omnetpp.org/omnetpp/manual/](https://doc.omnetpp.org/omnetpp/manual/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.ned` | [Hello.ned](Hello.ned) Syntax and behavior verified |

</details>
