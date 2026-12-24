# #047 Avro IDL

Canonical entry `Avro IDL`, type `data`, `language_id: 785497837`.

Compile an Avro IDL record with default Hello, World!, read the default and preserve the greeting during Avro binary encode/decode.

## Toolchain and reproduction

Official Apache Avro tools and core Java APIs, 1.12.0. Test environment: **Windows x64**.

Download avro-tools-1.12.0.jar from the official Maven Central repository into .tools. Use a JDK to run the Java source. The local check used Microsoft OpenJDK 21.0.12.1.

Command/procedure from the example directory:

```text
java -jar .tools/avro-tools-1.12.0.jar idl hello.avdl hello.avpr; java --class-path .tools/avro-tools-1.12.0.jar AvroCheck.java hello.avpr
```

Exit 0; Hello, World!; PASS: compiled IDL default; genuine Avro binary encode/decode.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

AvroCheck.java delegates protocol parsing, default access and serialization to org.apache.avro; it does not implement an Avro parser. The generated protocol and binary data are verification products in the work directory.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, exit codes, stdout/stderr,
toolchain and SHA-256 of artifacts. `path_normalization` describes the replacements of artifacts.
machine paths; source bytes remain those identified by checksums.
If the log only records the availability of the tools, no parsing or runtime is attested.
Tools, dependencies and verification products remain in the work directory.

## Primary sources

- [https://avro.apache.org/docs/1.12.0/idl-language/](https://avro.apache.org/docs/1.12.0/idl-language/)
- [https://avro.apache.org/docs/1.12.0/api/java/org/apache/avro/generic/GenericData.html](https://avro.apache.org/docs/1.12.0/api/java/org/apache/avro/generic/GenericData.html)
- [https://repo.maven.apache.org/maven2/org/apache/avro/avro-tools/1.12.0/](https://repo.maven.apache.org/maven2/org/apache/avro/avro-tools/1.12.0/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.avdl` | [hello.avdl](hello.avdl) verified |
