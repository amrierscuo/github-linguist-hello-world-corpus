# #464 Nemerle

## Verified on December 12, 2026

The Nemerle compiler ncc 1.2.0.547 compiled the original Hello.n into Hello.exe with exit code 0. Running Hello.exe on .NET Framework 4.8.1 printed the exact line Hello, World! and exited with code 0. A copy with an incomplete definition was rejected with a parse error.

Run `ncc.exe -no-color -out:Hello.exe Hello.n && Hello.exe`.

[Commands, toolchain, output and SHA-256](verification/native_20261212_net_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry and order from reference/languages.yml. The source and fixtures are original.

## Goal

Fill in Nemerle and print Hello, World!.

Hello module exposes Main():void; def defines audience and Console.WriteLine performs IO.

## Toolchain and reproduction

Original Nemerle/.NET compiler; version to be recorded

Commands from the example folder; use tools installed in PATH and a temporary copy for build/output. The test dependencies are isolated in work.

```text
ncc -out:Hello.exe Hello.n
```

```text
Eseguire Hello.exe dopo compilazione.
```

## Expected result and status

Hello, World! followed by a newline; exit0.

Artifact created: yes. syntax verified: no. behavior verified: no.

Documented source; no original parser/compiler/runtime performed for this item.

Commitments: Compiler Nemerle not prepared.

## Primary sources

- https://github.com/rsdn/nemerle
- https://rsdn.org/article/Nemerle/TheNemerleLanguage.xml

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.n` | [Hello.n](Hello.n) Syntax and behavior verified

</details>
