# #619 RobotFramework

Canonical entry `RobotFramework`, type `programming`, language_id `324`.

Run an original Robot Framework test that builds and compares the greeting.

## Toolchain and reproduction

Official Robot Framework test parser and execution engine — Robot Framework 7.5 (Python 3.13.9 on win32). Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Official Robot Framework 7.5 and Python 3.13.9.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
python -m robot --outputdir build --log NONE --report NONE hello.robot
```

Expected result: Hello, World! in the output or in the conforming data, according to the described scope.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

Real parser and runner, Should Be Equal test passed and Log To Console observed; XML output with SHA in the log.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Screenshot

![Screenshot of the RobotFramework sample](verification/screenshot_20261224.png)

Test of the sample in the log that Robot Framework® 7.5 wrote, shown in Google Chrome. The first step is open and shows the greeting. The title, the statistics and the entry of the suite were left out. The recorded test ran the same version on Windows.

Robot Framework is distributed under the Apache License 2.0. Icons: Open Iconic, © 2014 Waybury, MIT License. Their notice is kept with the image. Robot Framework® and its visual identity are registered trademarks of the Robot Framework ry (Robot Framework Foundation), used with permission. The image is excluded from the project's MIT License. [Open Iconic notice](../../site/screenshots/OpenIconic-MIT.txt), [Apache License 2.0](../../site/screenshots/licenses/Apache-2.0.txt), [Robot Framework](https://robotframework.org/), [License of its visual identity](https://github.com/robotframework/visual-identity).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/619.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51675652913/job/159738507732), [record with versions and SHA-256](verification/screenshot_20261224.json).

## Primary sources

- [https://robotframework.org/robotframework/latest/RobotFrameworkUserGuide.html](https://robotframework.org/robotframework/latest/RobotFrameworkUserGuide.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.robot` | [hello.robot](hello.robot), [main.robot](variants/resource-78a02e24/main.robot) created; verification pending |
| `.resource` | [hello.resource](variants/resource-78a02e24/hello.resource) created; verification pending |
