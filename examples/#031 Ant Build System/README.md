# #031 Ant Build System

`build.xml` is an Ant project with `hello` as default target; the official `echo` task produces the greeting.

Prerequisites: Java and Apache Ant 1.10.18. The official binary distribution was compared with the SHA-512 checksum published by Apache. The test used Microsoft OpenJDK 21.0.12.1 on Windows x64.

```sh
ant -f build.xml -projecthelp
ant -f build.xml -silent hello
```

The first command has Ant read the project and confirms the default target. The second ends with exit 0 and produces a `Hello, World!` line; the launcher used in the test also emits the `Buildfile: ...` information line. The log reports the equivalent Java commands with `org.apache.tools.ant.launch.Launcher`, `-nouserlib` and `-noclasspath`, which isolate the test from user additions.

Toolchain: **Apache Ant 1.10.18; Microsoft OpenJDK 21.0.12.1; Windows x64**.

Status: **Syntax and semantics verified.**

Evidence: [log of commands and SHA-256 of the sources](verification/toolchain.json). The log keeps exit code, stdout and stderr; the machine paths are normalized.

Primary sources:

- [Official documentation / source 1](https://ant.apache.org/manual/Tasks/echo.html)
- [Official documentation / source 2](https://ant.apache.org/manual/running.html)
- [Official documentation / source 3](https://downloads.apache.org/ant/binaries/apache-ant-1.10.18-bin.zip.sha512)
