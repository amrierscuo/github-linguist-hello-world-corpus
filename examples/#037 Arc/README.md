# #037 Arc

## Verified on December 18, 2026 with Arc 3.2

The original Arc 3.2 (`arc3.2.tar` from arclanguage.org) on Racket 9.3 loaded the unchanged `hello.arc`. It printed exactly Hello, World! and a newline, both through a loader that repeats the start of `as.scm` and through the shipped REPL. [Evidence](verification/native_20261218_arc32.json).

## Earlier run on October 8, 2026 (Anarki on Racket 8.18, unofficial, superseded)

Anarki stable (commit 8421605f, a community fork of Arc 3.2) on Racket 8.18 loaded the file with `racket -f as.scm hello.arc`. [Evidence](verification/result.json).

<details>
<summary>Earlier instructions and evidence</summary>

Print exactly Hello, World! followed by newline with prn in Arc.

## File

- `hello.arc`

## Toolchain and verification

Anarki stable (Arc 3.2 with community patches), commit 8421605f4a75a0f7fc9a0bed83a87affa1137fab; Racket 8.18 [cs].

Install Racket 8.18 and get Anarki at the commit used:

```sh
git clone https://github.com/arclanguage/anarki.git anarki
git -C anarki checkout 8421605f4a75a0f7fc9a0bed83a87affa1137fab
```

The commit belongs to the `stable` branch, based on Arc 3.2. From the folder
of the example, adapt the path of Anarki and start the official loader:

```sh
racket --version
racket -f /percorso/anarki/as.scm hello.arc
```

On Windows the same command accepts a quoted path to `as.scm`.
The minimal distribution of Racket must also have the packages required by
Anarki (e.g. `mzscheme`, `compatibility-lib` and `net-lib` ).
It runs the file and ends; it does not open the interactive loop when receiving a file.

## Expected result

Exit 0; stdout is exactly Hello, World! followed by a newline; stderr empty.

## State of the test

syntax verified. behavior verified.

Real execution with Anarki stable on Racket; it loads and evaluates the Arc source, with no emulation of the language in Python.

Actual Windows x64 test of 2026-10-08T11:01:56.068379+00:00: [log](verification/result.json).
The log includes the SHA-256 hash of the source, observed versions, commands, exit codes, stdout and stderr.

## Primary sources

- [https://arclanguage.github.io/](https://arclanguage.github.io/)
- [https://github.com/arclanguage/anarki/tree/8421605f4a75a0f7fc9a0bed83a87affa1137fab](https://github.com/arclanguage/anarki/tree/8421605f4a75a0f7fc9a0bed83a87affa1137fab)
- [https://github.com/arclanguage/anarki/blob/8421605f4a75a0f7fc9a0bed83a87affa1137fab/arc.arc](https://github.com/arclanguage/anarki/blob/8421605f4a75a0f7fc9a0bed83a87affa1137fab/arc.arc)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.arc` | [hello.arc](hello.arc) Syntax and behavior verified |

</details>
