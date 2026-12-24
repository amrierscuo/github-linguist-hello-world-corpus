# 0532: Perl: `.perl`

Role: Extension alias for the same text format as the main source.

Origin: Byte-identical copy of the original corpus source: examples/#532 Perl/hello.pl.

Required toolchain: Authentic Perl interpreter, This is perl 5, version 38, subversion 2 (v5.38.2) built for x86_64-linux-gnu-thread-multi. The log records the version used for the check. Other application environments remain unverified.

Proposed verification procedure, not performed, from the variant directory:

```text
Use the toolchain from the main README on the file hello.perl; any generated files and renames required by the compiler go in a working directory.
```

Expected result: The conforming result contains Hello, World!, according to the described scope.

Individual status: artifact created `true`, syntax verified `true`, behavior verified `true`. Greeting data or configuration alone does not establish execution.

Blockers:

- No blocker for the scope actually verified.

SHA-256 of variant files:

- `hello.perl`: `8282ea45dea2901f533f4afb329f4fb75983a128618abd230e065601b281fb4d`

Primary sources:

- https://perldoc.perl.org/perlintro

Additional test actually performed:

Original Perl: compile check; execution of the driver or TAP with prove. The .al has only verified syntax because AutoLoader is not exercised.

Log: `verification/native.json`. The proposed procedures above that were not run are distinct from the commands recorded in the log.

Tool/version observed: This is perl 5, version 38, subversion 2 (v5.38.2) built for x86_64-linux-gnu-thread-multi
