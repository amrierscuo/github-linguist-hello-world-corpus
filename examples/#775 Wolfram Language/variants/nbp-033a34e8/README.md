# 0775: Wolfram Language: `.nbp`

Minimal Hello World notebook stored with the Wolfram Player `.nbp` extension.

Main artifact: `hello.nbp`. It has the same content as the [`.nb` variant](../nb-af372417/hello.nb): a `Text` cell with `Hello, World!` and an `Input` cell with `Print["Hello, World!"]`.

Why it is unsigned: a genuine Player notebook ends with a Wolfram `NotebookSignature` line. Only Wolfram's discontinued Player publishing tools could add it, and Wolfram Engine has no `NBP` export format: `Export["hello.nbp", notebook]` writes an ordinary `.nb` without the signature. This file is therefore a Hello World notebook in the `.nbp` container, not a signed Player notebook.

Control provided, from the folder of the variant:

```text
wolframscript -file verify_nbp.wls hello.nbp   (Import as NB, read the Text cell, look for the NotebookSignature line)
```

Expected result: a `Notebook` expression whose `Text` cell reads `Hello, World!`, with no Player signature.

Status: syntax and behavior pending. Not yet checked with Wolfram Engine or opened in Wolfram Player.

## History

Until 2026-12-17 this variant used a genuine third-party Player notebook, `Principle of Least Action.nbp` by Jason Gross (MIT, 232 KB). It was not a Hello World and made up almost half of the repository's language statistics, so it was replaced to keep one small Hello World per extension. The former file remains in the Git history, and [`verification/native.json`](verification/native.json) keeps its Wolfram Engine 15.0 check as reference.

Primary sources:

- [https://reference.wolfram.com/language/guide/ListingOfAllFormats.html](https://reference.wolfram.com/language/guide/ListingOfAllFormats.html)
- [https://reference.wolfram.com/language/ref/format/NB.html](https://reference.wolfram.com/language/ref/format/NB.html)
