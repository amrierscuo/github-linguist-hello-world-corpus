# #697 TL-Verilog

## Verification status

Syntax: **verified** with the TL-X.org SVGen compiler fork 8b0a745130a3 ([evidence](verification/native_20261119_wave800_main.json)). Behavior: **pending**: Redwood EDA SandPiper, the official runtime, has not run this sample. Since 2026-12-17 the corpus counts only a language's official or reference toolchain as verification. The behavior check recorded below used Icarus Verilog on adapted SVGen output, which is not the official runtime, so it is kept as reference evidence and is not counted (reopened on 2026-12-18).

## Run on November 19, 2026 (syntax counted; behavior check unofficial, not counted)

The upstream compiler lowered the 1a greeting design. The verification adapted its legacy net declaration for Icarus Verilog, which simulated the generated design and emitted the exact greeting.

Run `svgen <recorded inputs>; iverilog -g2012 -s hello -o greeting.vvp <generated SystemVerilog>; vvp greeting.vvp`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave800_main.json).

[Earlier evidence](verification/native.json).

[Prior attempt](verification/native_20261119_wave800_prior_attempt.json).

<details>
<summary>Earlier instructions and evidence</summary>

Voce canonica `TL-Verilog`, tipo `programming`, language_id `118656070`.

Translate a TL -Verilog signal that brings the 13 byte ASCII greeting to a SV output.

## Toolchain and reproduction

Required genuine sandpiper-saas compiler/runtime, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Request translator TL -Verilog SandPiper/SVGen compatible with TL -X1d and SV simulator.

Comando/procedura from the directory of the example, unless explicit indications:

```text
sandpiper-saas -i hello.tlv -o build/hello.sv; iverilog -g2012 -o build/hello.vvp build/hello.sv; vvp build/hello.vvp
```

Expected result: Hello, World! in the conformed result, according to the framework described.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

The TLV block defines the signal and binds it to a wire SV; the greeting is hexadecimal data, so a result display makes the text. Authentic translator not configured; flag pending.

Remaining requirements:

- Required sandpiper-saas toolchain and matching execution/format resources are not configured.

Log reale: [native.json](verification/native.json), con comandi, versioni, exit code,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the sun
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://github.com/TL-X-org/tlv-comp](https://github.com/TL-X-org/tlv-comp)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.tlv` | [hello.tlv](hello.tlv) syntax verified; behavior pending (unofficial reference run only) |

</details>
