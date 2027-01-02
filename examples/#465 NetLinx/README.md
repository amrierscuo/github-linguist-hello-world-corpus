# #465 NetLinx

Canonical entry and order from reference/languages.yml. The source and fixtures are original.

## Goal

Execute the NetLinx startup code that writes Hello, World! to diagnostic channel0.

PROGRAM_NAME and DEFINE_START define the program. SEND_STRING 0 uses a NetLinx expression string with the value of greeting.

## Toolchain and reproduction

AMX NetLinx Studio 3.5 build 960, from Harman's [NetLinx Studio 3 article](https://harman.helpjuice.com/en_US/netlinx-studio-3). Its command-line compiler is `nlrc.exe` 2.5.2.300, installed under `Common Files\AMXShare\COM`.

From a temporary copy of the example folder:

```text
nlrc.exe "hello.axs"
```

Then load the token file on a NetLinx controller and run DEFINE_START.

## Expected result and status

The compiler reports 0 errors and 0 warnings and writes `hello.tkn`. On a controller, the diagnostic device 0 shows Hello, World!.

Rank **B** ([what the ranks mean](../../docs/RANKS.md)). The original compiler compiled it; it did not run on an AMX controller.

The compiler accepted `hello.axs` with 0 errors and 0 warnings (8629 bytes of compiled code). A copy with `SEND_STRING` misspelled was rejected with error C10233. See the [evidence](verification/native_20261213_nlrc_main.json).

Remaining requirement: no AMX NetLinx controller is available, so DEFINE_START has not run and the diagnostic output was not observed.

## Primary sources

- https://www.amx.com/ko/site_elements/amx-language-reference-guide-netlinx-programming-language

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.axs` | [hello.axs](hello.axs), [driver.axs](variants/axi-f70cf351/driver.axs) syntax verified with nlrc 2.5.2.300; behavior pending |
| `.axi` | [hello.axi](variants/axi-f70cf351/hello.axi) syntax verified with nlrc 2.5.2.300; behavior pending |
