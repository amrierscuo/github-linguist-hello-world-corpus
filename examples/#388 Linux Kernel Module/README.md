# #388 Linux Kernel Module

## Verification status

Syntax and behavior: **verified** on December 27, 2026 with the build system and the module loader of Linux 7.0.0.

## Official run on December 27, 2026

The kernel's own build system built the module from the unchanged files, and wrote a `hello.mod` with the same content as the sample's. The running kernel then loaded the module, and the kernel log shows the greeting:

```text
$ sudo insmod hello.ko
$ sudo dmesg --notime
hello: loading out-of-tree module taints kernel.
hello: module verification failed: signature and/or required key missing - tainting kernel
Hello, World!
```

The build refused a copy without a semicolon. A copy whose start function returns an error was not loaded: insmod answered Invalid parameters. The run was on a GitHub-hosted Ubuntu 24.04 runner. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/52119836674/job/161161956370), [check script](../../tools/official/388.sh) and [commands, output and SHA-256](verification/native_20261227_official.json).

Limits:

- `hello.mod` is a file that the build writes: the list of the objects of the module. The build wrote `./hello.o`, with the folder in front, and the sample has the same line.
- The two other lines of the kernel log are the usual warnings for a module that is not part of the kernel and is not signed.

## Earlier run on November 5, 2026

Kbuild of Linux 6.8 built the module. It was not loaded. [Evidence](verification/native_20261105_batch_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Associate .mod and Kbuild metadata with the original module that contains the greeting.

## Toolchain

Compatible Linux kernel headers/Kbuild toolchain; version to be recorded

## Commands and procedure

Copy Kbuild/hello.c into build; make -C <kernel-headers> M=< path-absolute-build> modules; compare hello.mod by normalizing the prefix of the object folder

## Expected result

Kbuild generates hello.mod referring to hello.o; offline build accepted; the module contains the greeting message and MODULE_DESCRIPTION.

## Status

Syntax and behavior verification pending.

Linux Kernel Module in the baseline is a .mod. The hello.mod data format is the textual sample of the object list, with its illustrative path; Kbuild and hello.c provide the real context. It is not a .ko binary and cannot be loaded directly. The expected future verification is offline compilation/metadata; kernel init/runtime is not certified

Remaining requirements:
- Kernel header/Kbuild build tree not set up; offline compilation and .mod regeneration pending.

## Primary sources

- [https://docs.kernel.org/kbuild/modules.html](https://docs.kernel.org/kbuild/modules.html)
- [https://docs.kernel.org/kbuild/makefiles.html](https://docs.kernel.org/kbuild/makefiles.html)
- [https://github.com/torvalds/linux/blob/master/scripts/Makefile.build](https://github.com/torvalds/linux/blob/master/scripts/Makefile.build)

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.mod` | [hello.mod](hello.mod) syntax and behavior verified |
