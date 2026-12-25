# #385 Limbo

## Verified on December 18, 2026 with Inferno Fourth Edition

Vita Nuova's Inferno Fourth Edition (20091218), the hosted emulator for Windows from the official distribution, compiled the unchanged `hello.b` with its own Limbo compiler (`limbo hello.b`) and ran `hello.dis` in the Dis virtual machine on Windows 11. The program printed Hello, World! followed by a newline. [Evidence](verification/native_20261218_inferno_4e_limbo.json).

## Screenshot

![Screenshot of the Limbo sample](verification/screenshot_20261224.png)

Complete display of Inferno, which ran as a program on Linux and was built from its source of April 2026. In the Shell window the sample was compiled and run. The recorded test used the Inferno Fourth Edition of 2009 on Windows 11.

Inferno, © Lucent Technologies, Vita Nuova Holdings and others, MIT License. The full notice is kept with the image. Inferno and Limbo are registered trademarks of Vita Nuova Holdings Limited in the USA and other countries. The image is excluded from the project's MIT License. [Inferno notice](../../site/screenshots/Inferno-NOTICE.txt), [Inferno](https://github.com/inferno-os/inferno-os).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/385.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51675652913/job/159738507565), [record with versions and SHA-256](verification/screenshot_20261224.json).

## Earlier run on November 19, 2026 (Infernode Limbo compiler and Dis VM, unofficial, superseded)

The compatible native Limbo compiler compiled the original module and the real Dis emulator invoked its init function, emitting the exact greeting.

Run `limbo -I <inferno module dir> -o hello.dis hello.b && emu -r <tree> -c1 /dis/hello-corpus.dis`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave800_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Compile a Limbo module for Inferno that uses Sys->print.

## Toolchain

Inferno/Limbo; version to be recorded

## Commands and procedure

In the Inferno runtime: limbo -o hello.dis hello.b;./ hello.dis

## Expected result

Loads the Sys module and writes Hello, World! plus newline.

## Status

Syntax and behavior verification pending.

init exposes the Inferno shell interface and loads the genuine Sys module. Sys/Draw interfaces come from the runtime; they are not stubs included in the corpus.

Remaining requirements:
- Limbo compiler and Inferno Dis VM not available; Sys/Draw import and runtime pending.

## Primary sources

- [https://www.vitanuova.com/inferno/limbo.html](https://www.vitanuova.com/inferno/limbo.html)
- [https://www.vitanuova.com/inferno/papers/limbo.html](https://www.vitanuova.com/inferno/papers/limbo.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.b` | [hello.b](hello.b), [hello.b](variants/m-f7140aa0/hello.b) created; verification pending |
| `.m` | [hello.m](variants/m-f7140aa0/hello.m) created; verification pending |

</details>
