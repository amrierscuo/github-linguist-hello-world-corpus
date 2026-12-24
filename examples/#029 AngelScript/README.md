# #029 AngelScript

`hello.as` defines `void main()` and calls `print()` registered by the host of the official `asrun` runner. `print` is a function of the demonstrative host, not an intrinsic function of any AngelScript integration.

Prerequisite: the sample runner in `/sdk/samples/asrun/` from the AngelScript 2.38.0 SDK, built with a C++ compiler together with the engine and required add-ons. The locally built Linux runner ran under Ubuntu WSL. Its version and hash are recorded in the log. The binary is not included in the corpus.

```sh
asrun hello.as
```

Expected output exact:

```text
Hello, World!
```

The test performed includes compilation of the source to bytecode by the engine and the call of `main()` in the VM. Invoking `asrun` without a file prints version and usage with exit 255: that code belongs to the information command, while the execution of the example ends with exit 0.

Toolchain: **AngelScript SDK 2.38.0; official asrun runner compiled with GNU C++ on Ubuntu WSL x86_64**.

Status: **Syntax and semantics verified.**

Evidence: [log of commands and SHA-256 of the sources](verification/toolchain.json). The log keeps exit code, stdout and stderr; the machine paths are normalized.

Primary sources:

- [Official documentation / source 1](https://www.angelcode.com/angelscript/sdk/docs/manual/doc_samples_asrun.html)
- [Official documentation / source 2](https://github.com/anjo76/angelscript/releases/tag/v2.38.0)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.as` | [hello.as](hello.as) verified |
| `.angelscript` | [hello.angelscript](variants/ext-angelscript-2e616e67656c736372697074/hello.angelscript) created; verification pending |
