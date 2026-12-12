# 0741: VBA: `.cls`

## Latest recorded verification

**Syntax and behavior verified** for `.cls`. Excel's VBA editor imported the LF-only hello.cls as a standard module and treated the class header as code, which raised Compile error: Expected: end of statement. VBA exports use CR LF, so the file was converted to CR LF with no other byte changed; Excel then imported it as the class module CorpusGreeting, and New CorpusGreeting returned exactly Hello, World! from Message(). [Recorded evidence](../../verification/native_20261212_excel_frm_cls.json).

Modulo classe VBA esportabile/importabile con attributi di classe e metodo Message.

Provenience: original example written for the role of this suffix.

Artefatto principale: `hello.cls`.

Control provided, from the folder of the variant:

```text
Office VBA: import hello.cls, create CorpusGreeting, Debug.Print instance.Message
```

Expected result: Immediate Window Hello, World!.

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://learn.microsoft.com/en-us/office/vba/language/concepts/getting-started/creating-a-class-module](https://learn.microsoft.com/en-us/office/vba/language/concepts/getting-started/creating-a-class-module)
