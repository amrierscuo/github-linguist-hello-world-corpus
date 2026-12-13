# 0775: Wolfram Language: `.nbp`

Third-party Wolfram Player notebook. It is not a Hello World program.

Provenance: `Principle of Least Action.nbp` by Jason Gross, from [JasonGross/principle-of-least-action](https://github.com/JasonGross/principle-of-least-action) (MIT). It was saved as a Player notebook by Mathematica 7 and committed upstream in 2010. Bytes are identical to upstream; only the file name drops the spaces. This exception to the original-example rule is recorded here and in `source_provenance.json`.

Why a third-party file: a genuine `.nbp` ends with a Wolfram `NotebookSignature` line written by Mathematica Player Pro tooling. Wolfram Engine 15.0 has no `NBP` export format: `Export["hello.nbp", notebook]` writes an ordinary `.nb` without the signature. A renamed `.nb` was therefore not used.

Main artifact: `PrincipleOfLeastAction.nbp`.

Supporting files:

- `LICENSE-JasonGross-MIT.txt`: the upstream MIT license.
- `source_provenance.json`: upstream commit, license and SHA-256.
- `verify_nbp.wls`: the Wolfram Engine check script.
- `verification/native.json`: the Wolfram Engine check result.

Control provided, from the folder of the variant:

```text
wolframscript -file verify_nbp.wls PrincipleOfLeastAction.nbp   (Import as NB, count cells, look for the NotebookSignature line)
```

Expected result: a `Notebook` expression with 163 styled cells, the title "The Principle of Least Action", and a Player notebook signature.

Status: genuine third-party artifact; syntax verified with Wolfram Engine 15.0; behavior not verified (not opened in Wolfram Player, signature not validated).

## License

Copyright (c) 2023 Jason Gross. MIT License; see `LICENSE-JasonGross-MIT.txt`.

Primary sources:

- [https://github.com/JasonGross/principle-of-least-action](https://github.com/JasonGross/principle-of-least-action)
- [https://reference.wolfram.com/language/guide/ListingOfAllFormats.html](https://reference.wolfram.com/language/guide/ListingOfAllFormats.html)
- [https://reference.wolfram.com/language/ref/format/NB.html](https://reference.wolfram.com/language/ref/format/NB.html)
