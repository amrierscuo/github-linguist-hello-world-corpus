# #811 crontab

## Verification status

Syntax and behavior: **verified** on December 24, 2026 with Vixie cron 3.0pl1.

## Official run on December 24, 2026

The crontab format belongs to cron. Ubuntu's cron, which is based on Paul Vixie's program, installed the unchanged file and ran its command at 09:00. The clock of the container started ten seconds earlier:

```text
$ crontab crontab
$ faketime "2026-01-05 08:59:50" cron -f
Subject: Cron <root@…> printf 'Hello, World!\n'

Hello, World!
```

A copy with the hour 99 was refused: bad hour. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726783156) and [commands, output and SHA-256](verification/native_20261224_official.json).

Limit:

- cron sends the output by mail. A small replacement for sendmail saved that mail, and it is shown here in part.

## Reference run on October 8, 2026 (unofficial, not counted)

python-crontab 3.4.0, an independent parser, read the line, and the command printed the greeting. [Evidence](verification/result.json).

<details>
<summary>Earlier instructions and evidence</summary>

Parse a crontab line and run only its command in the local fixture.

## Toolchain

CPython3.13.9; python-crontab3.4.0

## Procedure

pip install python-crontab; python verify.py

## Expected result

Schedule 0 9 * * * valid; command emits Hello, World!.

## Status

syntax and behavior verified.

The existing parser reads time and command; the command is tried once. No cron is installed or scheduled.

Real check 2026-10-08T13:38:34.781824+00:00: [log](verification/result.json).
The log includes SHA-256 of sources/checker, versions, commands, exit codes, stdout/stderr and the scope of the check.

## Primary sources

- [https://man7.org/linux/man-pages/man5/crontab.5.html](https://man7.org/linux/man-pages/man5/crontab.5.html)
- [https://gitlab.com/doctormo/python-crontab](https://gitlab.com/doctormo/python-crontab)

</details>
