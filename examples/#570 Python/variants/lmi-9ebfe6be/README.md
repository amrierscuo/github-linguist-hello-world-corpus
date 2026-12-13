# 0570: Python: `.lmi`

## Latest recorded verification

**Syntax and behavior verified** for `.lmi`. Linguist added .lmi for scripts run by lmishell, the OpenLMI shell that wraps the Python interpreter. lmishell from openlmi-tools 0.10.4 (Python 2.7.15 with pywbem 0.7.0 and M2Crypto 0.36.0) ran lmishell hello.lmi and printed exactly Hello, World!, exit 0. A script printing type(connect).__name__ printed function, so the code ran inside the lmishell namespace rather than plain Python; a copy with Hello, LMIShell! printed that, and a copy missing the closing parenthesis failed with SyntaxError. [Recorded evidence](../../verification/native_20261213_lmishell_lmi.json).

File: [hello.lmi](hello.lmi). Sources: [Linguist pull request 816](https://github.com/github-linguist/linguist/pull/816), [openlmi-tools on PyPI](https://pypi.org/project/openlmi-tools/0.10.4/) and [OpenLMI documentation](https://github.com/openlmi/openlmi-doc).

Check: `lmishell hello.lmi`.

<details>
<summary>Earlier status</summary>

Canon suffix .lmi of the Python language.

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
