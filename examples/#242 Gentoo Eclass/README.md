# #242 Gentoo Eclass

## Verified on November 18, 2026

Portage executed the original eclass and its actual inherit/EXPORT_FUNCTIONS consumer in its disposable package image. The installed executable printed the exact greeting.

Run `ebuild hello-world-1.0.ebuild install (isolated overlay); run its image/usr/bin/hello-world`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

[Earlier evidence](verification/result.json).

<details>
<summary>Earlier instructions and evidence</summary>

Export src_install from an EAPI 8 eclass and install the hello-world script in its consumer ebuild.

## Toolchain

GNU bash, version 5.2.21(1)-release (x86_64-pc-linux-gnu)

## Commands and procedure

bash -n hello-world.eclass; bash -n hello-world-1.0.ebuild; insert the eclass in eclass/ of a temporary overlay; ebuild hello-world-1.0.ebuild install

## Expected result

Portage resolves inherit hello-world and EXPORT_FUNCTIONS; image contains hello-world printing the greeting.

## Status

syntax verified; behavioral verification pending.

The original eclass handles EAPI 8 and exports hello-world_src_install. A consumer is included to make future verification concrete. Bash -n verifies the host language; inheritance, metadata and newbin require real Portage and remain to be tried.

Actual verification of 2026-10-08T12:15:43.041537+00:00 on WSL Ubuntu 24.04.3 x86_64: [log](verification/result.json).
The log keeps the SHA-256 of sources and checker, the actual versions and commands, exit codes, stdout/stderr and test limits.

Remaining requirements:
- Gentoo Portage package environment not available: native install/inherit phases pending.

## Primary sources

- [https://devmanual.gentoo.org/eclass-writing/index.html](https://devmanual.gentoo.org/eclass-writing/index.html)
- [https://projects.gentoo.org/pms/latest/pms.html](https://projects.gentoo.org/pms/latest/pms.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.eclass` | [hello-world.eclass](hello-world.eclass) Syntax and behavior verified |

</details>
