# 0305: IRC log: `.irclog`

Role: Offline textual IRC transcript in timestamp/nickname format; no real session or message.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: WeeChat logger/backlog; version to be recorded. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
Open the transcript as UTF-8 text; verify the structure [HH:MM:SS] <nick> message
```

Expected result: One line with an illustrative nickname and Hello, World!

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.

SHA-256 of variant files:

- `hello.irclog`: `edd45d668d6d4f44d6f6c3f38cd85528e56e258ef96554560ba9a1ff1ef1101c`

Primary sources:

- https://github.com/github-linguist/linguist/tree/main/samples/IRC%20log
- https://weechat.org/files/doc/devel/weechat_user.en.html
- https://github.com/weechat/weechat/tree/main/src/plugins/logger
