# #014 APL

`hello.apl`, encoded in UTF-8, assigns to the `⎕` output quad the string
`Hello, World!`. The result is a line on the terminal.

## Verified on December 18, 2026 with GNU APL 2.0

GNU APL 2.0 (SVN 3506M), the native Windows build from ftp.gnu.org, ran the unchanged `hello.apl` on Windows 11. `apl-2.0.exe --script --OFF -f hello.apl`, with stdin from NUL and `APL_LIB_ROOT` set to the GNU APL folder, exited 0 with an empty stderr and printed `Hello, World!` followed by CRLF. GNU APL prints one more CRLF when the session ends; a run with an empty input file prints only that CRLF. GNU APL was installed into a scratch folder for this run and uninstalled afterwards. [Evidence](verification/native_20261218_gnu_apl.json).

## Earlier run with dzaima/APL (unofficial, superseded)

The reference run uses the APL interpreter **dzaima/APL**, implemented in Java,
at commit `5eb0a4205e27afa6122096a25008474eec562dc0`. It is an APL dialect;
the result does not imply complete compatibility with other interpreters.
It requires Git, JDK and Python for the verifier. In
PowerShell, from the example folder:

```powershell
git clone https://github.com/dzaima/APL .tools/dzaima-apl
git -C .tools/dzaima-apl checkout 5eb0a4205e27afa6122096a25008474eec562dc0
New-Item -ItemType Directory -Force -Path .tools/classes | Out-Null
$sources = Get-ChildItem .tools/dzaima-apl/src/APL -Recurse -Filter *.java | ForEach-Object { '"' + $_.FullName.Replace('\', '/') + '"' }
$sources | Set-Content -Encoding utf8 .tools/sources.txt
javac -encoding UTF-8 -d .tools/classes '@.tools/sources.txt'
jar --create --file .tools/APL.jar --main-class APL.Main -C .tools/classes .
java -jar .tools/APL.jar -f hello.apl
python verify.py --jar .tools/APL.jar
```

The build can issue a Java notice on the deprecation of `finalize()`;
the build carried out with OpenJDK 21 has succeeded.

## Result of the earlier dzaima/APL run

syntax and behavior checked on Windows (unofficial reference run, not counted) through the compiled interpreter.
The check observed code 0, empty stderr and stdout
exactly `b'Hello, World!\r\n'` on Windows. The checker accepts only one
LF or CRLF terminator. `verify.py` starts Java and
compares stdout; it does not interpret APL. See `verification.log`.
The interpreter's code and JAR are excluded from the corpus.

## Primary sources

- [GNU APL](https://www.gnu.org/software/apl/)
- [dzaima/APL: author's repository](https://github.com/dzaima/APL)
- [dzaima/APL: build at the verified commit](https://github.com/dzaima/APL/blob/5eb0a4205e27afa6122096a25008474eec562dc0/build)
- [dzaima/APL: -f invocation and UTF-8 reading](https://github.com/dzaima/APL/blob/5eb0a4205e27afa6122096a25008474eec562dc0/src/APL/Main.java)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.apl` | [hello.apl](hello.apl) Syntax and behavior verified |
| `.dyalog` | [hello.dyalog](variants/ext-dyalog-2e6479616c6f67/hello.dyalog) created; verification pending |
