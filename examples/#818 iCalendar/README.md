# #818 iCalendar

## Latest recorded verification

Latest extension checks:
- `.ical`: icalendar: parse and serialize/reparse an event, preserve its summary and validate date ordering. [Evidence](verification/native_20261104_followup_2e6963616c.json).

Parse an original iCalendar event and preserve the greeting in the roundtrip.

## Toolchain

CPython3.13.9; icalendar7.3.0

## Procedure

pip install icalendar; python verify.py

## Expected result

Hello, World!

## Status

syntax and behavior verified.

UID uses example.invalid; no event is imported into real calendars. The parser decodes the comma escaping and preserves Summary/date.

Real check 2026-10-08T13:38:35.257218+00:00: [log](verification/result.json).
The log includes SHA-256 of sources/checker, versions, commands, exit codes, stdout/stderr and the scope of the check.

## Primary sources

- [https://www.rfc-editor.org/rfc/rfc5545](https://www.rfc-editor.org/rfc/rfc5545)
- [https://icalendar.readthedocs.io/](https://icalendar.readthedocs.io/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.ics` | [hello.ics](hello.ics) verified |
| `.ical` | [hello.ical](variants/ical-1b64d378/hello.ical) syntax and behavior verified |