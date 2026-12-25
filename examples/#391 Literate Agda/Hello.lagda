\documentclass{article}
\begin{document}
This literate program uses the Main type of the Agda standard library.
\begin{code}
module Hello where
open import IO using (Main; run; putStrLn)

main : Main
main = run (putStrLn "Hello, World!")
\end{code}
\end{document}
