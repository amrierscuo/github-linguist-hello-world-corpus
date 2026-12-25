# #008 AIDL

## Verification status

Syntax and behavior: **verified** on December 25, 2026 with Google's aidl of Android SDK Build Tools 37.0.0.

## Official run on December 25, 2026

Google makes AIDL and this compiler. It made the Java interface from the unchanged file, `javac` compiled it, and `javap` showed what is in it:

```text
$ aidl --lang=java -I. -o .build corpus/hello/IHello.aidl
$ javac -d classes -cp android.jar .build/corpus/hello/IHello.java
$ javap -constants -cp classes corpus.hello.IHello
public interface corpus.hello.IHello extends android.os.IInterface {
  public static final java.lang.String DESCRIPTOR = "corpus.hello.IHello";
  public static final java.lang.String GREETING = "Hello, World!";
  public abstract java.lang.String getGreeting() throws android.os.RemoteException;
}
```

A copy without the semicolon after the constant was refused: syntax error, unexpected identifier. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51840617014/job/160270354682) and [commands, output and SHA-256](verification/native_20261225_official.json).

Limits:

- The comment in the sample was Italian. It was translated into English on this day; the contract is the same.
- An AIDL file is a contract. No Android service was started.

## Earlier run on November 4, 2026

The `aidl` compiler of Ubuntu 24.04, an older build of the same program, made the interface from the version with the Italian comment. [Evidence](verification/native_20261104_followup_main.json).

<details>
<summary>Original instructions and earlier status</summary>

`corpus/hello/IHello.aidl` declares an Android Binder contract: a constant
`GREETING` with the value `Hello, World!` and a method that returns a string.
An AIDL contract does not implement the service and does not print a message by itself.
The semantic goal of this example is to generate the Binder interface with
that constant and that signature.

## Toolchain and command

It requires the official `aidl` compiler of Android SDK Build Tools. From the
example folder, with `aidl` in PATH:

```powershell
New-Item -ItemType Directory -Force -Path .build | Out-Null
aidl --lang=java -I. -o .build corpus/hello/IHello.aidl
```

Expected result: `.build/corpus/hello/IHello.java`, without errors; the generated
class must contain `GREETING` and `getGreeting()` together with `Stub` / `Proxy`.
For IPC behavior, you also need to implement `IHello.Stub`, return
`GREETING`, expose it from a service and call it from an Android client.

## Status

created; syntax and behavior **not verified**. The `aidl` command is not present
in the PATH of the working environment. The file existence check is not
counted as validation of the language. See `verification.log`.

## Primary sources

- [Android Developers: AIDL definition and implementation](https://developer.android.com/develop/background-work/services/aidl)
- [Android SDK Build Tools](https://developer.android.com/tools/releases/build-tools)

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.aidl` | [IHello.aidl](corpus/hello/IHello.aidl) verified |
