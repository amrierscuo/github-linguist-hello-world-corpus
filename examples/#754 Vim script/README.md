# #754 Vim script

Run Vim script and record the greeting message.

Canonical type `programming`, language_id `388`.

Suggested toolchain: Vim.

From the example directory:

```sh
vim -Nu NONE -n -es -S hello.vim; read the message with redir in a headless harness.
```

Expected result: actual message Hello, World!.

In silent mode the message is captured with redir, without opening a UI.

Recorded status: syntax verified; behavior verified. Toolchain: Vim9 native script interpreter in headless mode. [Log](verification/result.json).

Sources:

- [Vim expression commands](https://vimhelp.org/eval.txt.html#%3Aechomsg)

## Screenshot

![Screenshot of the Vim script sample](verification/screenshot_20261224.png)

Complete window of gVim 9.1 with its toolbar and scroll bars hidden, its line numbers on and its text size set to 15. The script is above, and the greeting is in the last line. The recorded test used Vim 9.1 without a window.

Vim, by Bram Moolenaar and the Vim contributors, Vim License. The image is excluded from the project's MIT License. [Vim License](../../site/screenshots/licenses/Vim-License.txt), [Vim](https://www.vim.org/).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/754.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726784664), [record with versions and SHA-256](verification/screenshot_20261224.json).

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.vim` | [hello.vim](hello.vim), [make.vim](variants/vba-e8141d49/make.vim), [greeting.vim](variants/vba-e8141d49/greeting.vim), [make.vim](variants/vmb-7d7e8091/make.vim), [greeting.vim](variants/vmb-7d7e8091/greeting.vim) created; verification pending |
| `.vba` | [hello.vba](variants/vba-e8141d49/hello.vba) created; verification pending |
| `.vimrc` | [hello.vimrc](variants/vimrc-7b703895/hello.vimrc) created; verification pending |
| `.vmb` | [hello.vmb](variants/vmb-7d7e8091/hello.vmb) created; verification pending |
