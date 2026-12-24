# #388 Linux Kernel Module

## Latest recorded verification

**Syntax and behavior verified** on November 5, 2026.

Native Kbuild compiled the original external module, regenerated the canonical .mod object list modulo its temporary directory prefix, and embedded both greeting and module description. No module was loaded or kernel init executed.

[Native commands, versions, outputs and SHA-256](verification/native_20261105_batch_main.json).

## Extension results

- `.mod`: syntax and behavior verified.

<details>
<summary>Original instructions and earlier status</summary>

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

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.mod` | [hello.mod](hello.mod) syntax and behavior verified |

</details>
