# Clarion #119 verification

## Result

The unchanged [`hello.clw`](../examples/%23119%20Clarion/hello.clw) passed the Clarion2Java 1.19 compiler and the generated Java source compiled with Microsoft OpenJDK 21.0.12.1. A user-provided screenshot shows the expected dialog title `Greeting`, text `Hello, World!`, and `OK` button.

This is a bounded check with Clarion2Java 1.5, an independent third-party Clarion-to-Java implementation. It does not establish compatibility with SoftVelocity Clarion. The Java session was still active after the screenshot and was stopped by the runner, so natural termination after dialog dismissal remains unverified. The tracker therefore records syntax verified and semantics pending.

Full commands, timestamps, hashes, limitations and discarded attempts are in the [verification record](../examples/%23119%20Clarion/verification/clarion2java_20261215.json). The screenshot is stored at [`hello_dialog_user_capture.png`](../examples/%23119%20Clarion/verification/hello_dialog_user_capture.png).

## Toolchain notes

- The bundle was downloaded from [Clarion2Java on SourceForge](https://sourceforge.net/projects/clarion2java/files/). Its included license is LGPL-3.0. The archive and JARs were used locally and are not redistributed here.
- The documented `java -jar` compiler command failed because the compiler manifest names `clarion-runtime-1.52.jar`, while this bundle contains runtime 1.53. Supplying the bundle's JARs explicitly on the classpath allowed the unchanged sample to compile.
- One exploratory launch put the example JARs before the generated classes and opened the bundled Database Manager instead. That run was discarded. The accepted launch puts the generated classes first and the screenshot shows the expected `Greeting` dialog.
- The canonical `.clw` file was not modified; its SHA-256 is `6213c4c543483a42642fb41cf3c08bb16177b046bad0bd9e8fa66f1d0e7cc133`.

## Update on December 17, 2026

This run is no longer counted as syntax verification. The corpus now counts only a language's official or reference toolchain, and Clarion2Java is an independent third-party implementation. #119 Clarion is pending for both syntax and behavior; the evidence record is kept as reference. The corpus has 831 main samples with verified syntax and 830 with verified behavior.

## Update on December 22, 2026

#119 Clarion is now verified for syntax and behavior from a contributor's run in SoftVelocity Clarion 11.1. See the [new record](../examples/%23119%20Clarion/verification/native_20261222_softvelocity_11_1.json).
