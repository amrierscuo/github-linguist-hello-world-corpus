# #795 Xtend

## Verified on November 18, 2026

The official Xtend toolchain compiled the unchanged program to Java and JVM bytecode. The generated class printed the exact greeting.

Run `mvn compile; java -cp <compiled classes and Xtend dependencies> Hello`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry and order from reference/languages.yml. The source and fixtures are original.

## Goal

Fill in Xtend and print Hello, World!.

Original Xtend program with val and println. A Java compiler applied directly to the file does not verify Xtend.

## Toolchain and reproduction

Eclipse Xtend compiler/Xbase, version to be recorded

Commands from the example folder; use tools installed in PATH and a temporary copy for build/output. The test dependencies are isolated in work.

```text
Eclipse Xtend: compilare Hello.xtend nel progetto Java di prova e avviare Hello.main
```

## Expected result and status

Hello, World! on stdout.

Artifact created: yes. syntax verified: no. behavior verified: no.

Documented source; no original parser/compiler/runtime performed for this item.

Blockers: Xtend/Xbase compiler not set up; Java generation and execution pending.

## Primary sources

- https://eclipse.dev/xtend/documentation/102_basics.html

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.xtend` | [Hello.xtend](Hello.xtend) Syntax and behavior verified |

</details>
