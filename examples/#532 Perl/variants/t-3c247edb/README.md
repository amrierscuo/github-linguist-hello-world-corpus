# 0532: Perl: `.t`

Role: Perl TAP test with value assertion and diagnostic, not main output.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: Authentic Perl interpreter, This is perl 5, version 38, subversion 2 (v5.38.2) built for x86_64-linux-gnu-thread-multi. The log records the version used for the check. Other application environments remain unverified.

Proposed verification procedure, not performed, from the variant directory:

```text
prove hello.t
```

Expected result: One TAP test PASS; verified value Hello, World!

Individual status: artifact created `true`, syntax verified `true`, behavior verified `true`. Greeting data or configuration alone does not establish execution.

Blockers:

- No blocker for the scope actually verified.

SHA-256 of variant files:

- `hello.t`: `0c2d700513ea3f0d8014dbd466a432b932812ea5a1b8b6fe9ec8b821a74fb2bc`

Primary sources:

- https://perldoc.perl.org/Test::More
- https://perldoc.perl.org/perlintro

Additional test actually performed:

Original Perl: compile check; execution of the driver or TAP with prove. The .al has only verified syntax because AutoLoader is not exercised.

Log: `verification/native.json`. The proposed procedures above that were not run are distinct from the commands recorded in the log.

Tool/version observed: This is perl 5, version 38, subversion 2 (v5.38.2) built for x86_64-linux-gnu-thread-multi
