f = $ScriptCommandLine[[2]];
nb = Import[f, "NB"]; t = Import[f, "Text"];
Print["head=", Head[nb]];
Print["text=", First[Cases[nb, Cell[x_String, "Text", ___] :> x, Infinity], None]];
Print["signature=", StringContainsQ[t, "(* NotebookSignature "]];
