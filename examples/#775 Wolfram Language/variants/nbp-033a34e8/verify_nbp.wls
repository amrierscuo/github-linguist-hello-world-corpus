f = $ScriptCommandLine[[2]];
nb = Import[f, "NB"]; t = Import[f, "Text"];
Print["head=", Head[nb]];
Print["cells=", Length[Cases[nb, Cell[_, _String, ___], Infinity]]];
Print["title=", First[Cases[nb, Cell[x_String, "Title", ___] :> x, Infinity], None]];
Print["signature=", StringContainsQ[t, "(* NotebookSignature "]];
Print["playerDockedCells=", StringContainsQ[t, "\"MathematicaPlayer\""]];
