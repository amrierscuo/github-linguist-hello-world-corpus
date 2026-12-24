# #760 WDL

Canonical entry `WDL`, type `programming`, language_id `374521672`.

The workflow runs the `hello` task, which writes the greeting to its stdout. `read_string(stdout())` reads the file and the workflow exposes `greeting.message` equal to `Hello, World!`.

## Toolchain and reproduction

Original miniwdl 1.15.0, Python 3.12.3, official udocker 1.3.17 backend with englib 1.2.11 and official image `ubuntu:20.04`. Test on Ubuntu 24.04 WSL2 x86_64, with an ordinary Linux user.

Install the packages in a dedicated Python environment outside the corpus. Set `UDOCKER_DIR` and `UDOCKER_TMP` to dedicated working folders.

```sh
python3 -m venv /path/to/wdl-env
. /path/to/wdl-env/bin/activate
python3 -m pip install miniwdl==1.15.0 udocker==1.3.17
export UDOCKER_DIR=/path/to/wdl-work/udocker
export UDOCKER_TMP=/path/to/wdl-work/tmp
mkdir -p "$UDOCKER_DIR" "$UDOCKER_TMP"
udocker install
udocker pull ubuntu:20.04
python3 verify.py
miniwdl check hello.wdl
MINIWDL__SCHEDULER__CONTAINER_BACKEND=udocker MINIWDL__CALL_CACHE__GET=false MINIWDL__CALL_CACHE__PUT=false miniwdl run hello.wdl --dir /path/to/wdl-runs > /path/to/result.json
python3 verify_output.py /path/to/result.json
```

Replace the `/path/to` paths with your own working folders outside the clone. The first command requires `venv` support in your Python installation. The final checker compares both the workflow value and the stdout and stderr actually produced by the task. udocker runs the container in user space and does not require starting Docker or reconfiguring a daemon.

## Status and evidence

Artifact created, syntax verified, behavior verified.

The original miniwdl runner ends with exit code 0, returns `{"greeting.message": "Hello, World!"}` and the task produces exactly `Hello, World!` followed by newline, without stderr. The parsing/typecheck and the checker on the real results pass. `miniwdl check` reports the preexisting notice `NameCollision` for the `greeting` name; the

[Log runtime](verification/runtime.json) with timestamp UTC, versions, commands, exit code, output, runner logs, image digest and sources/checker hash. The previous parsing test remains in [result.json](verification/result.json). The backend is officially included in miniwdl, classified BETA by documentation. The test certifies this minimal workflow in this minimum environment

## Primary sources

- [WDL specification](https://github.com/openwdl/wdl/blob/wdl-1.0/SPEC.md)
- [Original miniwdl](https://github.com/chanzuckerberg/miniwdl)
- [Official miniwdl backends, including udocker](https://miniwdl.readthedocs.io/en/latest/runner_backends.html)
- [Original udocker](https://github.com/indigo-dc/udocker)

## Extension coverage

Each suffix maintains its own test; the pending variants do not inherit verifications.

| Extension | File and status |
| --- | --- |
| `.wdl` | [hello.wdl](hello.wdl) syntax and behavior verified |
