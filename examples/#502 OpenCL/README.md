# #502 OpenCL

Canonical entry `OpenCL`, type `programming`, language_id `263`, Linguist group `C`.

## Goal

The kernel writes the 13 ASCII bytes of `Hello, World!` into the `output` buffer, using global IDs from 0 to 12.

## Toolchain and reproduction

PoCL 5.0+debian, LLVM 16.0.6 compiler, PyOpenCL 2023.1.3, NumPy 1.26.4 and Python 3.12.3 on Ubuntu 24.04 WSL2 x86_64. The runtime exposes a software CPU OpenCL device. The test explicitly selects PoCL and does not require a physical GPU.

Ubuntu prerequisites: `pocl-opencl-icd`, `python3-pyopencl` and the OpenCL ICD loader. The checker and sources do not install packages.

From the example folder, with caches in a workbook external to the corpus:

```sh
mkdir -p /path/to/cache/pocl /path/to/cache/pyopencl
POCL_CACHE_DIR=/path/to/cache/pocl PYOPENCL_CACHE_DIR=/path/to/cache/pyopencl python3 verify_runtime.py hello.cl
POCL_CACHE_DIR=/path/to/cache/pocl PYOPENCL_CACHE_DIR=/path/to/cache/pyopencl python3 verify_runtime.py variants/opencl-1927a002/hello.opencl
```

Replace `/path/to/cache` with your own working folder. The previous Clang frontend verification remains reproducible with `clang -x cl -cl-std=CL1.2 -fsyntax-only hello.cl`.

## Status and evidence

Created artifacts, syntax verified, behavior verified for both extensions.

`verify_runtime.py` reads each original source without modifying it, compiles it as OpenCL C 1.2, creates an OpenCL buffer and submits 13 work-items. The real readback produces exactly `Hello, World!`. The checker also checks that eight following sentinel bytes remain unchanged, then completes the runtime queue.

[Runtime log](verification/runtime.json) with versions, actual device, commands, exit code, output, hashes of the native libraries and of the files. [Variant log](variants/opencl-1927a002/verification/runtime.json) separately records the build and dispatch of the `.opencl` file. The previous syntax-only tests remain in [clang.json](verification/clang.json) and in the variant's `native.json` log.

## Primary sources

- [Khronos OpenCL C](https://registry.khronos.org/OpenCL/specs/3.0-unified/html/OpenCL_C.html)
- [Official PoCL CPU drivers](https://portablecl.org/docs/html/drivers.html)
- [Original PyOpenCL](https://documen.tician.de/pyopencl/)

## Extension coverage

Each suffix maintains its own test; the pending variants do not inherit verifications.

| Extension | File and status |
| --- | --- |
| `.cl` | [hello.cl](hello.cl) syntax and behavior verified |
| `.opencl` | [hello.opencl](variants/opencl-1927a002/hello.opencl) syntax and behavior verified |
