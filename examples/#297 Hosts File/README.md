# #297 Hosts File

## Verification status

Syntax and behavior: **verified** on December 24, 2026 with GNU C Library 2.39.

## Official run on December 24, 2026

On Linux the resolver of the GNU C Library reads this file. The unchanged sample took the place of /etc/hosts for one command only:

```text
$ getent -s files hosts hello-world.example.invalid
192.0.2.1       hello-world.example.invalid
```

With an impossible address in a copy, the resolver found no entry and getent ended with 2. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726783156) and [commands, output and SHA-256](verification/native_20261224_official.json).

Limit:

- A host name cannot hold a space or an exclamation mark, so the greeting is the name hello-world.

## Reference run on October 8, 2026 (unofficial, not counted)

python-hosts 1.1.3, an independent parser, read the same entry. [Evidence](verification/toolchain.json).

<details>
<summary>Earlier instructions and evidence</summary>

Entry and canonical order of the corpus's `reference/languages.yml`. Sources and fixtures are original.

## Goal

Parse an illustrative Hosts File that maps hello-world.example.invalid to 192.0.2.1.

A hostname does not contain the spaces or punctuation of the greeting: the appropriate equivalent is the name hello-world. The original Hosts parser reads only the explicit path of the fixture; the operating system file is not written or used as a resolver.

## Toolchain and reproduction

python-hosts1.1.3, CPython3.13.9

Commands in the example folder with the tools available in PATH. Use a temporary copy for build and output; test dependencies are isolated in work.

```text
python verify.py
```

## Expected result and status

IPv4 entry with address 192.0.2.1 and hello-world.example.invalid name; exit 0.

Artifact created: yes. syntax verified: yes. behavior verified: yes.

The `verification/toolchain.json` log records provenance and versions, SHA-256 of sources, actual commands, exit/stdout/stderr and test scope.

## Primary sources

- https://man7.org/linux/man-pages/man5/hosts.5.html
- https://github.com/jonhadfield/python-hosts
- https://www.rfc-editor.org/rfc/rfc6761.html

</details>
