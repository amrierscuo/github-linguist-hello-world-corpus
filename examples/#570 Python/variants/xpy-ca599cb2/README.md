# 0570: Python: `.xpy`

## Latest recorded verification

**Syntax and behavior verified** for `.xpy`. hello.xpy follows the Antelope convention in the official antelope_contrib repository: a .xpy file is plain Python source without a shebang, and the Antelope make rule builds the program by concatenating the Antelope xpy template, xpy.contrib and the .xpy file. Python 3.13.7 parsed the file and ran it, printing exactly Hello, World!; a copy with greeting("Antelope") printed Hello, Antelope!, and a copy missing the closing parenthesis failed with SyntaxError: '(' was never closed. The commercial Antelope base template was not available, so the concatenated program was not built. [Recorded evidence](../../verification/native_20261213_python_xpy.json).

File: [hello.xpy](hello.xpy). Sources: [Antelope make rule](https://github.com/antelopeusersgroup/antelope_contrib/blob/master/first/makes/antelopemakerules.common), [xpy.contrib](https://github.com/antelopeusersgroup/antelope_contrib/blob/master/first/python_template/xpy.contrib), [a real .xpy program](https://github.com/antelopeusersgroup/antelope_contrib/blob/master/bin/utility/pftidy/pftidy.xpy) and [Linguist pull request 111](https://github.com/github-linguist/linguist/pull/111).

Check: `python hello.xpy`.

<details>
<summary>Earlier status</summary>

Canon suffix .xpy of the Python language.

Provenience: original example written for the role of this suffix.

Control provided, from the folder of the variant:

```text
Nessun comando eseguito; occorre il generatore/importatore descritto nelle fonti.
```

Expected result: a genuine artifact esportato/generato from its original tool.

Status: blocked; no simulated artifact; syntax and behavior not verified.

The Python canonical association is known, but the specific producer of this suffix is not documented by an identified primary source; an arbitrary alias is not assumed.

Primary sources:

- [https://docs.python.org/3/tutorial/inputoutput.html](https://docs.python.org/3/tutorial/inputoutput.html)

</details>
