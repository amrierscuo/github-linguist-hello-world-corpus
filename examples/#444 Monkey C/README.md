# #444 Monkey C

## Verified on November 19, 2026

The official compiler built the exact project against the recorded fenix7 profile. The official isolated simulator ran it and emitted the exact greeting.

Run `monkeyc -f monkey.jungle -d fenix7 -g -o greeting.prg -y <ephemeral DER key>; monkeydo greeting.prg fenix7`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave800_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Monkey C`, type `programming`, language_id `231751931`.

Launch a Garmin Connect IQ application and write the greeting to the simulator console.

## Toolchain and reproduction

Required genuine toolchain not available/configured, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Requires the Garmin Connect IQ SDK, a fenix7 device and a local developer key. The manifest and the PNG/XML resources are original.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
monkeyc -f monkey.jungle -d fenix7 -y developer_key.der -o build/greeting.prg; connectiq; monkeydo build/greeting.prg fenix7
```

Expected result: Hello, World!

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

The greeting is a System.println call in the getInitialView path; SDK/simulator not configured. No verification is inferred from the XML alone.

Remaining requirements:

- Garmin Connect IQ SDK, target-device simulator and local developer signing key are not configured.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://developer.garmin.com/connect-iq/connect-iq-basics/your-first-app/](https://developer.garmin.com/connect-iq/connect-iq-basics/your-first-app/)
- [https://developer.garmin.com/connect-iq/api-docs/Toybox/System.html](https://developer.garmin.com/connect-iq/api-docs/Toybox/System.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.mc` | [GreetingApp.mc](source/GreetingApp.mc) Syntax and behavior verified |

</details>
