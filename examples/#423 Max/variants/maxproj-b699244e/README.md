# 0423: Max: `.maxproj`

Role: Authored textual Max project descriptor with structure attested by a project published by its author: greeting name and local patcher. Fixed illustrative dates (2000-01-01); it is not claimed to be an export from an executed Max.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: Cycling ’74 Max 8+. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
Original Max: open hello.maxproj in a working directory; confirm the project and local top-level hello.maxpat; run the patcher and read the console.
```

Expected result: Hello, World! project with greeting patcher; original schema/loading pending.

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.
- Max unavailable: JSON is written according to a project structure attested but the application scheme and the project loading were not verified.

SHA-256 of variant files:

- `hello.maxpat`: `0891aa513d9e3cedeb7b8d09e835264e3e52aa063c028c4627230767117e8540`
- `hello.maxproj`: `613a5748c7b92e814d820b79bcdc68e28914abde73e883de3d26400bbdd3dc05`

Primary sources:

- https://docs.cycling74.com/userguide/projects/
- https://github.com/rennyhyde/HARD2500/blob/main/HARD_2500.maxproj
- https://docs.cycling74.com/reference/message/
- https://docs.cycling74.com/reference/print/
