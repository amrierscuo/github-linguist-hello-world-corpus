# #697 TL-Verilog

## Verified on December 18, 2026 with Redwood EDA SandPiper 1.15

Redwood EDA's SandPiper 1.15 (2026/12/06 beta) compiled the unchanged `hello.tlv` without errors, reached through the sandpiper-saas 1.1.1 client, which sends the file to Redwood EDA's compile service. It produced `hello.sv` and `hello_gen.sv`. Verilator 5.020 built and simulated the generated SystemVerilog on a GitHub-hosted Ubuntu 24.04 runner; the simulation printed Hello, World!, followed by Verilator's own `$finish` notice. [Workflow run](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/50382885147) from [verify-official.yml](../../.github/workflows/verify-official.yml). [Evidence](verification/native_20261218_sandpiper.json).

## Earlier run on November 19, 2026 (TL-X.org SVGen syntax check; Icarus Verilog behavior check, unofficial; superseded)

The upstream compiler lowered the 1a greeting design. The verification adapted its legacy net declaration for Icarus Verilog, which simulated the generated design and emitted the exact greeting.

Run `svgen <recorded inputs>; iverilog -g2012 -s hello -o greeting.vvp <generated SystemVerilog>; vvp greeting.vvp`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave800_main.json).

[Earlier evidence](verification/native.json).

[Prior attempt](verification/native_20261119_wave800_prior_attempt.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `TL-Verilog`, type `programming`, language_id `118656070`.

Translate a TL-Verilog signal that carries the 13 ASCII bytes of the greeting to a SV output.

## Toolchain and reproduction

Required genuine sandpiper-saas compiler/runtime, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Requires a TL-Verilog SandPiper/SVGen translator compatible with TL-X1d and an SV simulator.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
sandpiper-saas -i hello.tlv -o build/hello.sv; iverilog -g2012 -o build/hello.vvp build/hello.sv; vvp build/hello.vvp
```

Expected result: Hello, World! in the compliant result, according to the framework described.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

The TLV block defines the signal and binds it to an SV wire; the greeting is hexadecimal data, so displaying the result produces the text. Authentic translator not configured; flag pending.

Remaining requirements:

- Required sandpiper-saas toolchain and matching execution/format resources are not configured.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://github.com/TL-X-org/tlv-comp](https://github.com/TL-X-org/tlv-comp)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.tlv` | [hello.tlv](hello.tlv) Syntax and behavior verified |

</details>
