# #335 Java Server Pages

Render a JSP page that returns Hello, World! as text.

Canonical type `programming`, language_id `182`.

Suggested toolchain: Apache Tomcat with Jasper JSP compiler and runtime Servlet.

From the example directory:

```sh
java -cp "$TOMCAT_CLASSPATH" Verify.java build/tomcat
```

Expected result: HTTP 200, content-type text/plain, body Hello, World! followed by a newline.

The JSP directive and expression require Jasper; a generic HTML parser does not verify their compilation.

Recorded status: syntax verified; behavior verified. Toolchain: OpenJDK 21.0.12 + Apache Tomcat/Jasper 10.1.42 + ECJ 3.33.0. [Log](verification/result.json).

Sources:

- [Apache Tomcat — Jasper JSP engine](https://tomcat.apache.org/tomcat-10.1-doc/jasper-howto.html)

The checker starts Tomcat only on 127.0.0.1 and a system-assigned port, requests the page, checks body and Content-Type and stops/destroys the server in finally. The generated Jasper files go into build/tomcat.

Classpath: tomcat-embed-core, tomcat-embed-el and tomcat-embed-jasper 10.1.42; ecj 3.33.0; jakarta.annotation-api 2.1.1. Original artifacts from Maven Central. On Windows separate the JARs with semicolons, on Unix with colons.

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.jsp` | [hello.jsp](hello.jsp), [hello.jsp](variants/tag-2e34b808/hello.jsp) created; verification pending |
| `.tag` | [hello.tag](variants/tag-2e34b808/hello.tag) created; verification pending |
