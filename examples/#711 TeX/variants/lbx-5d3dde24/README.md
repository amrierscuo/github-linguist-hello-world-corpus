# 0711: TeX: `.lbx`

Localization biblatex redefines a note string without inventing keys.

Origin: original example written for the role of this suffix.

Main artifact: `hello.lbx`.

Planned check, from the variant folder:

```text
biblatex: DeclareLanguageMapping{english}{hello}; render bibliography string and
```

Expected result: localization string Hello, World!

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://www.latex-project.org/help/documentation/](https://www.latex-project.org/help/documentation/)
- [https://ctan.org/pkg/biblatex](https://ctan.org/pkg/biblatex)
- [https://wiki.contextgarden.net/ConTeXt_and_Lua_programming](https://wiki.contextgarden.net/ConTeXt_and_Lua_programming)
