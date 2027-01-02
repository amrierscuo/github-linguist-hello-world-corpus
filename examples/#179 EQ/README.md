# #179 EQ

Define an EQ Greeting class with a static value method that returns Hello, World!.

## Toolchain

EQ from the Jkop project. The native compiler is `eqc`, shipped in the Eqela EDK (`www.eqela.com/download/`, now 404; the archived download page only kept a login redirect). No distributable copy of `eqc` has been found.

## Commands and procedure

Integrate Greeting.eq into a Jkop EQ project and call Greeting.value() in its harness; compiler command to be identified

## Expected result

The `value` method returns exactly `Hello, World!`.

## Status

Rank **F** ([what the ranks mean](../../docs/RANKS.md)). No program for this language could be found. Original program still to run: The Jkop project's EQ compiler, eqc from the Eqela EDK.

Linguist: Jkop/Job and Esther Technologies header, public class and public static methods with return(...). The syntax resembles C#, but is not treated as C# and does not invent a console entry point. The fragment is original and the EQ toolchain remains to be identified before any verification flag.

Remaining requirements:
- `eqc` (Eqela EDK) is no longer distributed; no syntax verification or method call.

## Documentary evidence (not a verification flag)

These author sources support the form of `Greeting.eq`. They do not replace a compiler or parser check, so the rank stays F.

- **Same construct in the official framework source:** `eqela/jkop-eq`, [`src/eq.api/API.eq` lines 25-30](https://github.com/eqela/jkop-eq/blob/edfae7801e0c113c3d2758c661383a0fbdf50019/src/eq.api/API.eq#L25-L30) declares `public class API` with `public static String version()` returning `return(VALUE("version"));`. This has the same shape as `public class Greeting` / `public static String value()` / `return("Hello, World!");`.
- **Official Hello World is graphical, not equivalent:** the Eqela sample "Graphical Hello World" ([archived page](https://web.archive.org/web/2015/http://www.eqela.com/develop/samples/eqela.samples.hello), Job and Esther Technologies, 2012-2013) defines `class Main : AlignWidget, EventReceiver` and shows `"Hello World"` in a `LabelWidget`. It has no console entrypoint or returned string, so it cannot be copied as the reference form.
- **Console entrypoint documented by the framework:** [`apidoc/apiref.txt`, `Command`](https://github.com/eqela/jkop-eq/blob/edfae7801e0c113c3d2758c661383a0fbdf50019/apidoc/apiref.txt#L1396-L1407) describes command line entry points as classes implementing `Command` with a `main` method that receives the command and its parameters.

## Primary sources and format reference

- [https://github.com/github-linguist/linguist/blob/main/samples/EQ/String.eq](https://github.com/github-linguist/linguist/blob/main/samples/EQ/String.eq)
- [https://github.com/github-linguist/linguist/blob/main/samples/EQ/SEButtonEntity.eq](https://github.com/github-linguist/linguist/blob/main/samples/EQ/SEButtonEntity.eq)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.eq` | [Greeting.eq](Greeting.eq) created; verification pending |
