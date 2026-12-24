# 0159 Darcs Patch: variant `.darcspatch`

Role: Textual alias of the same format and the same program/dataset as the original model.

Variant type: **alias**. Byte-identical copy of examples/#159 Darcs Patch/hello.dpatch

Byte-identical copy of the stated model: byte equality is not equivalent to a new toolchain test on the new suffix.

## Verification command or procedure

From the variant directory, except for explicit references to the model. `<output>`
indicates an external temporary directory; dependencies and compiled products are not
part of the deliverable.

```text
Darcs in the fixture's temporary repository: darcs apply --dry-run hello.darcspatch; apply in the temporary repo and read greeting.txt.
```

Expected result: Application exit 0 and greeting.txt exactly Hello, World! followed by newline.

## Status

Artifact: **created**.
syntax: **not verified**. behavior: **not verified**.
No positive flag is inherited from the main sample or another suffix.
Checking only the bytes or metadata does not establish parsing or execution.

Remaining requirements:
- The variant has not yet been checked with the native toolchain indicated.

## Primary sources

- [https://darcs.net/Using/Commands](https://darcs.net/Using/Commands)
- [https://darcs.net/Using/Send](https://darcs.net/Using/Send)
- [https://darcs.net/Binaries](https://darcs.net/Binaries)
- [https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml](https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml)
