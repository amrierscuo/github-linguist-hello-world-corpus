# #441 Module Management System

## Verification status

Syntax and behavior: **verified** on December 23, 2026 with VSI MMS V4.0-5 on OpenVMS x86-64 V9.2-3.

## Official run on December 23, 2026

VSI MMS ran the target of the unchanged file:

```text
$ MMS /DESCRIPTION=descrip.mms HELLO

Hello, World!
$ SHOW SYMBOL $STATUS
  $STATUS == "%X10000001"
```

It ran in a QEMU virtual machine started from the disk image of VSI's Community License Package. The SHA-256 computed on OpenVMS matches the published file.

A copy with other text printed that text. MMS rejected a copy without the colon as a syntax error, and a copy without the `HELLO` target.

The `.mmk` variant was not run and stays pending.

[Commands, output and SHA-256](verification/native_20261223_openvms.json).

![DCL and MMS samples on the OpenVMS console](verification/native_20261223_openvms.png)

## Reference run on November 22, 2026 (unofficial, not counted)

The offline OpenVMX guest read back the original description. MMK selected HELLO and ran its DCL recipe, which printed the exact line `Hello, World!`. MMK returned VMS condition 1 (SS$_NORMAL). The OpenVMX DCL launcher displayed an abort label and exposed its own failure value %X0000002C in $STATUS.

Run `MMK /DESCRIPTION=SYS$SYSROOT:[SYSMGR]DESCRIP.MMS /RULES_FILE=SYS$SYSROOT:[SYSMGR]CORPUS_RULES.MMS /VERIFY=ALL /LOG HELLO`.

[Commands, toolchain, output and SHA-256](verification/native_20261122_wave800_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Module Management System`, type `programming`, language_id `235`.

Invoke WRITE SYS$OUTPUT from an OpenVMS Module Management System target.

## Toolchain and reproduction

Required genuine toolchain not available/configured, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Requires OpenVMS and VSI MMS or compatible MMK, with DCL.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
MMS /DESCRIPTION=descrip.mms HELLO
```

Expected result: Hello, World!

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

Original DCL target and action; no OpenVMS environment available.

Remaining requirements:

- OpenVMS with MMS/MMK is not available.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://docs.vmssoftware.com/docs/vsi-decset-for-openvms-guide-to-the-module-management-system.pdf](https://docs.vmssoftware.com/docs/vsi-decset-for-openvms-guide-to-the-module-management-system.pdf)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.mms` | [descrip.mms](descrip.mms) created; syntax and behavior verified with VSI MMS on OpenVMS |
| `.mmk` | [hello.mmk](variants/mmk-3528f1de/hello.mmk) created; verification pending |

</details>
