# 0656: Shell: `.zsh-theme`

Zsh Prompt Theme: PROMPT modification in the trial process alone.

Origin: original example written for the role of this suffix.

Main artifact: `hello.zsh-theme`.

Planned check, from the variant folder:

```text
zsh -f -c 'source ./hello.zsh-theme; print -r -- "$PROMPT"'
```

Expected result: prompt include Hello, World!

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://zsh.sourceforge.io/Doc/Release/Prompt-Expansion.html](https://zsh.sourceforge.io/Doc/Release/Prompt-Expansion.html)
