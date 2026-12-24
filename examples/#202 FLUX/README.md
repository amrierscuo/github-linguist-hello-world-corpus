# #202 FLUX

## Verified on November 18, 2026

The published Flux compiler generated a real threaded server from the original dataflow program. The linked C++ host handled the dataflow after making its greeting print atomic for the threaded runtime and emitted the exact greeting.

Run `edu.umass.cs.flux.Main -r <generated> -t hello.fx; g++ ...; ./hello`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

[Earlier evidence](verification/native.json).

[Prior attempt](verification/native_20261118_wave736_prior_attempt.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `FLUX`, type `programming`, language_id `106`.

Define in UMass FLUX a GetGreeting source and a PrintGreeting node connected by a flow; the C++ implementations print the first event and terminate.

## Toolchain and reproduction

Required authentic toolchain not available/configured, unavailable / not verified. Test environment: **Windows x64**.

Requires the historical Java compiler of emeryberger/flux, distribution dependencies and the generated C++ driver. Follow the upstream procedure for the thread backend. mImpl.h is produced by the generator and is not invented in the corpus.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
In the official Flux checkout: ant; java -cp bin:lib/jdsl.jar:lib/javacuplex.jar:lib/getopt.jar edu.umass.cs.flux.Main -r build/server -t hello.fx; copy mImpl.cpp into the generated server; compile the generated C++ server with pthread; run it
```

Expected result: Generation/compilation successful; server emits one line Hello, World! and exits 0.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

This entry is FLUX for high-performance servers and task flows. The GetGreeting_out and PrintGreeting_in signatures follow the original backend. Terminating after the first event avoids an unlimited source loop; without a toolchain, no positive flags are assigned.

Remaining requirements:

- Historical UMass Flux Java compiler and generated C++ runtime are not built; mImpl.cpp depends on generated mImpl.h.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final location of the
sources verified in staging. Tool availability checks alone do not establish parsing
or execution. Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://github.com/emeryberger/flux](https://github.com/emeryberger/flux)
- [https://www.usenix.org/legacy/event/usenix06/tech/full_papers/burns/burns_html/__flux-usenix-06.html](https://www.usenix.org/legacy/event/usenix06/tech/full_papers/burns/burns_html/__flux-usenix-06.html)
- [https://github.com/github-linguist/linguist/tree/main/samples/FLUX](https://github.com/github-linguist/linguist/tree/main/samples/FLUX)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.fx` | [hello.fx](hello.fx) Syntax and behavior verified |
| `.flux` | [hello.flux](variants/ext-flux-2e666c7578/hello.flux) created; verification pending |

</details>
