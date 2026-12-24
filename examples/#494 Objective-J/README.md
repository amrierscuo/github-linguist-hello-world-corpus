# #494 Objective-J

Original canonical entry and order from reference/languages.yml.

Compile and invoke an original Objective-J method.

## Toolchain and reproduction

obj-transpiler 1.0.0-10; objj-runtime 0.4.6; Node.js 22.20.0. Test performed on Windows x64.

From the example folder, install isolated dependencies and check:

```text
npm --prefix .tools install --save-exact objj-transpiler@1.0.0-10 objj-runtime@0.4.6
node verify.cjs .tools hello.j
```

## Status and evidence

Artifact created; syntax verified; behavior verified.

The original compiler produces JavaScript, evaluated with the class and dispatch functions of the original Objective-J runtime. The checker invokes main and checks the emitted message. This procedure avoids only the runtime's Windows file loader, keeping the native compiler and dispatcher.

Expected result: Hello, World!

Real log: [verification/result.json](verification/result.json) with commands, versions, exit code, stdout/stderr and SHA-256. No access to cloud services or remote databases.

## Primary sources

- [https://www.cappuccino.dev/learn/objective-j.html](https://www.cappuccino.dev/learn/objective-j.html)
- [https://github.com/mrcarlberg/objj-runtime](https://github.com/mrcarlberg/objj-runtime)

## Extension coverage

Suffix checks are recorded separately.

| Extension | File and status |
| --- | --- |
| `.j` | [hello.j](hello.j) syntax and behavior verified |
| `.sj` | [hello.sj](variants/sj-c6e9356b/hello.sj) syntax and behavior verified |
