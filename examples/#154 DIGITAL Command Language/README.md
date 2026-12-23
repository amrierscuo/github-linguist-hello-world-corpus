# #154 DIGITAL Command Language

## Verification status

Syntax and behavior: **verified** on December 23, 2026 with DCL on VSI OpenVMS x86-64 V9.2-3.

## Official run on December 23, 2026

VSI OpenVMS ran the unchanged file:

```text
$ @HELLO.COM
Hello, World!
$ SHOW SYMBOL $STATUS
  $STATUS == "%X00000001"
```

It ran in a QEMU virtual machine started from the disk image of VSI's Community License Package. The SHA-256 computed on OpenVMS matches the published file.

A copy with other text printed that text. DCL reported copies with a missing closing parenthesis, an undefined symbol and an unknown verb.

Limit: after those warnings DCL went on to `EXIT 1`, so `$STATUS` does not reveal the errors. DCL also accepted a copy with a repeated `+` and an unclosed quote, and printed `0`.

[Commands, output and SHA-256](verification/native_20261223_openvms.json).

![DCL and MMS samples on the OpenVMS console](verification/native_20261223_openvms.png)

## Reference run on November 22, 2026 (unofficial, not counted)

The OpenVMX DCL interpreter, built from the pinned upstream source, executed the original command procedure through standard input. The assignment concatenated the two strings, WRITE SYS$OUTPUT printed exactly `Hello, World!`, and the process returned the DCL success status 1 specified by EXIT 1.

Run `DCL.EXE < hello.com`.

[Commands, toolchain, output and SHA-256](verification/native_20261122_wave800_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

The canonical entry and order come from the corpus's `reference/languages.yml`. Sources and fixtures are original; any dumps or bundles come from the stated tools.

## Goal

Perform an OpenVMS DCL procedure that concatenates and writes Hello, World!.

The .com file is a DIGITAL Command Language procedure. Each command line begins with $, greeting is a string symbol and WRITE uses SYS $ OUTPUT. The OpenVMS 1 status indicates success; it is not the POSIX error code 1.

## Toolchain and reproduction

VSI OpenVMS con DCL; versione effettiva da registrare

Commands in the example folder with the toolchain available in PATH. Use a temporary copy: databases, objects, audio and other test outputs do not belong to the corpus.

```text
@HELLO.COM
```

## Expected result and status

SYS $ OUTPUT contains Hello, World! and newline; EXIT 1 is the successful status of OpenVMS.

Artifact created: yes. syntax verified: no. behavior verified: no.

The source is documented; native parser/compilatore/runtime has not been performed for this item.

Commitments: OpenVMS/DCL unavailable; no native interpreter has been performed.

## Primary sources

- https://docs.vmssoftware.com/vsi-openvms-dcl-dictionary-a-m/
- https://docs.vmssoftware.com/vsi-openvms-dcl-dictionary-n-z/

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.com` | [hello.com](hello.com) created; syntax and behavior verified on OpenVMS |

</details>
