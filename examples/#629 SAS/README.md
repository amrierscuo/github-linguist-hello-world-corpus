# #629 SAS

## Verified on December 19, 2026 with SAS 9.4 M9 (SAS OnDemand for Academics)

The official SAS System (9.04.01M9P060525, Linux) ran the two lines of `hello.sas` in SAS Studio, and the log shows `Hello, World!` with no error or warning. One extra line after the sample printed the SAS version. [Evidence](verification/native_20261219_sas_ondemand.json) and [screenshot of the log](verification/native_20261219_sas_studio_log.png).

## Earlier run on November 19, 2026 (StatLang 0.2.0, unofficial, superseded)

Upstream StatLang expanded a SAS macro variable and its %PUT statement emitted the exact greeting. This proof covers the SAS macro subset used by the finalized code.

Run `python run_sas.py hello.sas`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave800_main.json).

[Prior attempt](verification/native_20261119_wave800_prior_attempt.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry and order from reference/languages.yml. The source and fixtures are original.

## Goal

Store the greeting in a SAS macro variable and write Hello, World! in the log.

`%let` stores the greeting and `%put` writes its value to the SAS log.

## Toolchain and reproduction

SAS 9.4 M9 (SAS Studio in SAS OnDemand for Academics). With a local SAS installation:

Commands from the example folder; use tools installed in PATH and a temporary copy for build/output. The test dependencies are isolated in work.

```text
sas hello.sas
```

## Expected result and status

Hello, World! in the SAS log.

Artifact created: yes. syntax verified: yes. behavior verified: yes.

## Primary sources

- https://support.sas.com/documentation/cdl/en/basess/58133/HTML/default/a002108635.htm

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.sas` | [hello.sas](hello.sas) Syntax and behavior verified |

</details>
