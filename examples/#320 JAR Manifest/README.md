# #320 JAR Manifest

Use an authentic JAR Manifest to launch the class that prints the greeting.

## Toolchain

Microsoft OpenJDK java/javac/jar 21.0.12.1

## Commands and procedure

javac -d build Hello.java VerifyManifest.java; java -cp build VerifyManifest MANIFEST.MF; jar --create --file build/hello.jar --manifest MANIFEST.MF -C Hello.class; java -jar build/hello.jar

## Expected result

java.util.jar.Manifest reads three correct attributes; JAR starts Hello and prints Hello, World!, exit 0.

## Status

syntax and behavior verified.

The original MANIFEST.MF uses CRLF and a trailing blank line. The jar tool and the launcher really read Main-Class; the custom attribute Corpus-Greeting keeps the text. Only sources and manifest are delivered, no binary class/JAR.

Actual verification of 2026-10-08T12:30:00.202779+00:00 on Windows x64: [log](verification/result.json).
The log keeps the SHA-256 of sources and checker, the actual versions and commands, exit codes, stdout/stderr and test limits.

## Primary sources

- [https://docs.oracle.com/en/java/javase/21/docs/specs/jar/jar.html](https://docs.oracle.com/en/java/javase/21/docs/specs/jar/jar.html)
- [https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/jar/Manifest.html](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/jar/Manifest.html)
