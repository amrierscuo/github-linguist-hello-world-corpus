# #119 Clarion

Show `Hello, World!` in a Clarion message window.

Canonical type: `programming`; GitHub Linguist `language_id`: `59`.

## Source

[`hello.clw`](hello.clw) is the unchanged sample. Its Clarion directives and statements are indented because column one is reserved for labels.

## Status

Syntax and behavior: **verified** on 2026-12-22 with SoftVelocity Clarion 11.1.0 build 13855 on Windows 10. A contributor, Bruce511, built and ran the program and [posted the result](https://github.com/amrierscuo/github-linguist-hello-world-corpus/issues/1#issuecomment-7935926250): the `Greeting` window shows `Hello, World!`, and the process ends with exit code 0 after OK. The [verification record](verification/native_20261222_softvelocity_11_1.json) has the details.

**Whitespace difference:** the contributor's copy was not byte-identical. It had one space less before `PROGRAM`, Windows line endings and no final newline. Applying those three changes to `hello.clw` gives exactly the SHA-256 they reported, so nothing else differed:

```sh
python -c "import hashlib;b=open('hello.clw','rb').read();print(hashlib.sha256(b[1:].rstrip(b'\n').replace(b'\n',b'\r\n')).hexdigest())"
# edcacdd5039c076f77a38b1549fd593c2d2f293f54d6a6d37a8aa3fb039c911a
```

The difference has no meaning in Clarion: `PROGRAM` stays out of column one, which is reserved for labels. See the [whitespace rule](../../docs/AGENT_GUIDE.md#files-that-differ-only-in-whitespace).

A second contributor, PaulAttryde, [showed the program running](<https://clarionhub.com/t/could-someone-run-a-6-line-hello-world-in-clarion-for-me/9574/2>) in Clarion 6.0. That post has no hash or exit code, so it only supports the result.

## Reference run with an unofficial implementation

Before the run above, the unchanged source was translated by **Clarion2Java 1.5** (compiler 1.19, runtime 1.53, system runtime 1.11), an independent third-party implementation. The generated Java compiled with Microsoft OpenJDK 21.0.12.1.

The user-provided [dialog capture](verification/hello_dialog_user_capture.png) shows the expected title `Greeting`, text `Hello, World!`, and `OK` button. This verifies the displayed output through Clarion2Java, not compatibility with SoftVelocity Clarion. The Java run was still active when checked after the screenshot and was stopped by the runner, so natural process exit after dismissing the dialog remains unverified. This reference run is not counted as syntax or semantic verification.

The verification record includes the exact commands, tool versions, hashes, the discarded launch that selected a bundled sample instead of the generated class, and the initial manifest classpath failure. The downloaded LGPL-3.0 bundle and build products are not included in this repository.

## Expected result

A Windows dialog titled `Greeting` displays `Hello, World!` and an `OK` button. Closing the dialog should end the program.

## Sources

- [Clarion `PROGRAM` reference](https://www.clarion.help/doku.php?id=program_declare_a_program_.htm)
- [Clarion `MESSAGE` reference](https://clarion.help/doku.php?id=message_return_message_box_response_.htm)
- [SoftVelocity Clarion](https://www.softvelocity.com/clarion.html)
- [Clarion2Java project files](https://sourceforge.net/projects/clarion2java/files/)

## Extension coverage

| Extension | File | Status |
| --- | --- | --- |
| `.clw` | [`hello.clw`](hello.clw) | Verified in [SoftVelocity Clarion 11.1](verification/native_20261222_softvelocity_11_1.json) |
