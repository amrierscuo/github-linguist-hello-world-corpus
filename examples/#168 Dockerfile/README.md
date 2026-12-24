# #168 Dockerfile

## Verified on December 18, 2026 with Docker Engine 28.0.4

Docker Engine 28.0.4 built the unchanged `Dockerfile` with `docker build --no-cache` on a GitHub-hosted Ubuntu 24.04 runner, pulling `alpine:3.22.2` (digest `sha256:4b7ce07002c6…`). `docker run --rm` then started the image, whose `printf` printed Hello, World! and a newline, exit code 0. [Workflow run](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/50382879186) from [verify-official.yml](../../.github/workflows/verify-official.yml). [Evidence](verification/native_20261218_docker.json).

## Earlier run on November 18, 2026 (Google Kaniko v1.23.2, unofficial, superseded)

Kaniko built the original Dockerfile to a local OCI-compatible image. The actual image’s declared command ran in its unpacked root filesystem and printed the exact greeting.

Run `kaniko --dockerfile=<original> --no-push --tar-path=<local image>; unpack and run the produced image CMD`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

[Earlier evidence](verification/result.json).

<details>
<summary>Earlier instructions and evidence</summary>

Build and execute a container that prints Hello, World! with printf.

## Toolchain

Node.js v22.20.0; dockerfile-ast 0.7.1

## Commands and procedure

npm install; node check.cjs; docker build -t linguist-hello-dockerfile .; docker run --rm linguist-hello-dockerfile

## Expected result

Parser: FROM alpine: 3.22.2 and exec-form CMD correct; runtime expected stdout Hello, World! plus newline, exit 0.

## Status

syntax verified; behavioral verification pending.

Local parsing of the Dockerfile with a community library and parsing of the native JSON CMD. The Docker daemon is not active: no container has been built or executed. The base version is explicit; a future build will require access to the Alpine image. No publication planned.

Actual verification of 2026-10-08T12:00:44.301455+00:00 on Windows x64: [log](verification/result.json).
Hashes of sources/checker, actual versions and commands, exit codes, stdout/stderr and test limits are in the log.

Remaining requirements:
- Docker Engine not running: named pipe dockerDesktopLinuxEngine absent; build/run pending.

## Primary sources and format reference

- [https://docs.docker.com/reference/dockerfile/](https://docs.docker.com/reference/dockerfile/)
- [https://github.com/rcjsuen/dockerfile-ast](https://github.com/rcjsuen/dockerfile-ast)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.dockerfile` | [hello.dockerfile](variants/ext-dockerfile-2e646f636b657266696c65/hello.dockerfile) created; verification pending |
| `.containerfile` | [hello.containerfile](variants/ext-containerfile-2e636f6e7461696e657266696c65/hello.containerfile) created; verification pending |

</details>
