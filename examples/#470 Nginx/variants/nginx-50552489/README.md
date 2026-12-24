# 0470: Nginx: `.nginx`

Role: Extension alias for the same text format as the main source.

Origin: Byte-identical copy of the original corpus source: examples/#470 Nginx/hello.nginxconf.

Required toolchain: Nginx1.24.0 Ubuntu, Python3 of the local fixture. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
Use the toolchain from the main README on the file hello.nginx; any generated files and renames required by the compiler go in a working directory.
```

Expected result: Configuration accepted; HTTP200/exact body Hello, World!; CLEANUP confirmed.

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.

SHA-256 of variant files:

- `hello.nginx`: `41ef8b7f6b42418b067520314e2e5d2a710e0ec8f45adbac64988d5253ec981d`
- `verify.py`: `4726c2a66dd3ec19f94ddb8948571b052d1334f34814986d4c22170e8afba957`

Primary sources:

- https://nginx.org/en/docs/http/ngx_http_rewrite_module.html#return
- https://nginx.org/en/docs/switches.html
