\version "2.24.4"

#(define-markup-command (bk layout props arg) (markup?)
   (interpret-markup layout props
     #{
       \markup
       \with-color #(rgb-color 0 0 0)
       #arg
     #}))


\new score  {   \time 5/4 {c}} 

\markup \fontsize #10 \override #'(font-name . "consolas")
% {" ↓    ↓ ↑    ↑  ↓" }
{\bk " ↓    ↓ ↑  ↑  ↓" }
\markup \fontsize #10 \override #'(font-name . "consolas")
{\bk "|---- ---- ---- ----|" }

\markup \fontsize #10 \override #'(font-name . "consolas")
% {" ↓    ↓ ↑    ↑  ↓" }
{\bk " ↓    ↓ ↑    ↑  ↓" }
\markup \fontsize #10 \override #'(font-name . "consolas")
{\bk "|---- ---- ---- ----|" }

\markup {  \vspace #2 "" }

\markup \fontsize #10 \override #'(font-name . "consolas")
% {" ↓    ↓ ↑    ↑  ↓" }
{\bk " ↓    ↓  ↑  ↑↓  ↓" }
\markup \fontsize #10 \override #'(font-name . "consolas")
{\bk "|---- ---- ---- ----|" }

