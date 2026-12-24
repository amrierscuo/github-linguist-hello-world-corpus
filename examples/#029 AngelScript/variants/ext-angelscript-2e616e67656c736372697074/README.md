# 0029 AngelScript: variant `.angelscript`

Role: Textual alias of the same format and the same program/dataset as the original model.

Variant type: **alias**. Byte-identical copy of examples/#029 AngelScript/hello.as

Byte-identical copy of the stated model: byte equality is not equivalent to a new toolchain test on the new suffix.

## Verification command or procedure

From the variant directory, except for explicit references to the model. `<output>`
indicates an external temporary directory; dependencies and compiled products are not
part of the deliverable.

```text
Original AngelScript host: compile and invoke the function of the file hello.angelscript with the same engine as the model.
```

Expected result: Bytecode compilation and VM: exit 0; stdout exactly Hello, World! followed by a newline.

## Status

Artifact: **created**.
syntax: **not verified**. behavior: **not verified**.
No positive flag is inherited from the main sample or another suffix.
Checking only the bytes or metadata does not establish parsing or execution.

Remaining requirements:
- The variant has not yet been checked with the native toolchain indicated.

## Primary sources

- [https://www.angelcode.com/angelscript/sdk/docs/manual/doc_samples_asrun.html](https://www.angelcode.com/angelscript/sdk/docs/manual/doc_samples_asrun.html)
- [https://github.com/anjo76/angelscript/releases/tag/v2.38.0](https://github.com/anjo76/angelscript/releases/tag/v2.38.0)
- [https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml](https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml)
