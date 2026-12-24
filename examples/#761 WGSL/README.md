# #761 WGSL

Canonical entry `WGSL`, type `programming`, `language_id: 836605993`.

## Goal

Run the original compute shader `hello.wgsl`, which writes the 13 ASCII codes of `Hello, World!` into a storage buffer, and read the resulting buffer.

## Toolchain and reproduction

Authentic test with wgpu-py 0.32.0, wgpu-native 29.0.1.1 and CPython 3.12.3 on Ubuntu 24.04 WSL2 x86_64. The Vulkan backend is Mesa lavapipe 25.2.8, a CPU software device `llvmpipe (LLVM 20.1.2, 256 bits)`. It is not a measurement on physical GPU hardware.

Install `wgpu==0.32.0` in an isolated Python environment. The Vulkan loader and the Mesa lavapipe driver are required. The ICD used in the test is `/usr/share/vulkan/icd.d/lvp_icd.json`; on another system check the actual path. `XDG_RUNTIME_DIR` must point to an existing private directory with permissions 700, outside the corpus.

From the example directory, with the active Python environment and `XDG_RUNTIME_DIR` configured:

```sh
VK_ICD_FILENAMES=/usr/share/vulkan/icd.d/lvp_icd.json WGPU_BACKEND_TYPE=Vulkan python verify_compute.py
```

`verify_compute.py` requests a fallback adapter and checks that the type is `CPU` and the backend `Vulkan`. It compiles a pipeline from the WGSL file, zero-initializes a storage buffer of 52 bytes, runs one dispatch of one workgroup of 13 invocations, submits the commands and reads the buffer with `queue.read_buffer`. It verifies the thirteen `u32` values and prints the adapter report followed by the greeting.

The previous static test with Naga 27.0.3 is preserved. It can be repeated with Rust 1.90.0 using `cargo run --locked --manifest-path Cargo.toml -- hello.wgsl`; keep `CARGO_HOME` and `CARGO_TARGET_DIR` out of the corpus.

## Expected result and status

The values read from the buffer are:

```text
72 101 108 108 111 44 32 87 111 114 108 100 33
Hello, World!
```

Artifact created: yes. syntax verified: yes. behavior verified: yes.

Authentic pipeline, dispatch and readback on the CPU software device finish with exit code 0. The source `hello.wgsl` is unchanged. The previous Naga log is [verification/native.json](verification/native.json); the new complete test is [verification/runtime.json](verification/runtime.json). Environment, versions, adapter, commands, output, codes read and SHA-256 of the source, the driver and the native libraries used are recorded. Personal paths are replaced with placeholders.

The Python driver is verification support and remains excluded from the language statistics through the `verify_*` rule.

## Primary sources

- [WGSL specification](https://www.w3.org/TR/WGSL/)
- [Naga](https://github.com/gfx-rs/wgpu/tree/trunk/naga)
- [wgpu-py, compute without canvas and buffer reading](https://wgpu-py.readthedocs.io/en/stable/guide.html)
- [wgpu 0.32.0 distribution](https://pypi.org/project/wgpu/0.32.0/)
- [Mesa, frontend lavapipe software Vulkan](https://docs.mesa3d.org/sourcetree.html)
- [Mesa, Vulkan driver selection via ICD](https://docs.mesa3d.org/install.html)

## Extension coverage

Each suffix maintains its own test; the pending variants do not inherit verifications.

| Extension | File and status |
| --- | --- |
| `.wgsl` | [hello.wgsl](hello.wgsl) syntax and behavior verified |
