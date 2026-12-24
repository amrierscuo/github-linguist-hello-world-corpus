# #660 Sieve

## Latest recorded verification

**Syntax and behavior verified** on November 4, 2026.

Pigeonhole compiled the filter and the offline dry run planned fileinto INBOX.CorpusGreeting for the original .eml. No mail delivered.

[Native commands, versions, outputs and SHA-256](verification/native_20261104_followup_main.json).

## Extension results

- `.sieve`: syntax and behavior verified.

<details>
<summary>Original instructions and earlier status</summary>

Filter a Sieve message offline based on the greeting in the Subject.

## Toolchain

Sieve compiler/test engine

## Procedure

sievec hello.sieve; sieve-test hello.sieve hello.eml; verify fileinto INBOX.CorpusGreeting.

## Expected result

For the fixture with Subject= Hello, World! the result is fileinto INBOX.CorpusGreeting.

## Status

Syntax and behavior verification pending.

Original message with example.invalid addresses; verification planned offline, without sending anything.

Remaining requirements:
- Sieve compiler/offline test engine unavailable.

## Primary sources

- [https://www.rfc-editor.org/rfc/rfc5228](https://www.rfc-editor.org/rfc/rfc5228)
- [https://doc.dovecot.org/2.3/configuration_manual/sieve/](https://doc.dovecot.org/2.3/configuration_manual/sieve/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.sieve` | [hello.sieve](hello.sieve) syntax and behavior verified |

</details>
