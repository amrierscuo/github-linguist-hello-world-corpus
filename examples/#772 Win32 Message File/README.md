# #772 Win32 Message File

## Verification status

Syntax and behavior: **verified** on December 24, 2026 with Microsoft mc.exe 10.0.26100.0.

## Official run on December 24, 2026

Microsoft's Message Compiler is the program the format belongs to. It compiled the unchanged file, the SDK built a library from the result, and Windows read the message from it:

```text
> mc -h . -r . hello.mc
> rc /nologo /fo hello.res hello.rc
> link /nologo /DLL /NOENTRY /MACHINE:X64 /OUT:messages.dll hello.res
> powershell -File verify.ps1 -LibraryPath messages.dll
Hello, World!
```

A copy with a word in place of the message number was refused: expected keyword - one. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726783167) and [commands, output and SHA-256](verification/native_20261224_official.json).

## Reference run on October 8, 2026 (unofficial, not counted)

windmc of GNU binutils 2.41.90, an independent compiler, built the same message. [Evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Win32 Message File`, type `data`, language_id `950967261`.

Original Win32 message file: resource English 0x409, MessageId 1 and symbol CORPUS_GREETING, containing `Hello, World!`.

## Toolchain and reproduction

GNU MinGW binutils / Windows FormatMessageW, GNU windmc ( GNU Binutils) 2.41.90.20240122. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

The three Linux utilities are x86_64-w64-mingw32-windmc, x86_64-w64-mingw32-windres and x86_64-w64-mingw32-ld from GNU binutils 2.41.90.20240122; in the abbreviated command use their absolute paths. cpp is the local GNU preprocessor. Compiled products only in the external output directory; the final read requires Windows x64.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
Linux, from the external output directory: windmc -h . -r . <example>/hello.mc
windres --preprocessor=cpp --input hello.rc --output messages.o --output-format coff
ld --dll --entry=0 --output messages.dll messages.o
Windows: powershell -NoProfile -File verify.ps1 -LibraryPath <output>/messages.dll
```

Expected result: Hello, World! read by FormatMessageW and PASS.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

windmc compiles the .mc format, windres generates COFF and ld links a DLL containing only resources. Windows loads the DLL as data and FormatMessageW reads the English MessageId: the actual result is compared with the greeting. The DLL is not installed.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://learn.microsoft.com/en-us/windows/win32/eventlog/message-text-files](https://learn.microsoft.com/en-us/windows/win32/eventlog/message-text-files)
- [https://sourceware.org/binutils/docs/binutils/windmc.html](https://sourceware.org/binutils/docs/binutils/windmc.html)
- [https://learn.microsoft.com/en-us/windows/win32/api/winbase/nf-winbase-formatmessagew](https://learn.microsoft.com/en-us/windows/win32/api/winbase/nf-winbase-formatmessagew)

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.mc` | [hello.mc](hello.mc) verified |
