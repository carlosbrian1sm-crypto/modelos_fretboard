\version "2.24.4"
\include "çbold.ly"
\include "B-fretboard.ly"
\include "B-fretBrian.ly"
\include "APAGAR-fretBrian.ly"

\paper {
     top-margin = 8\mm bottom-margin = 7\mm left-margin = 18\mm right-margin = 18\mm
     oddHeaderMarkup = \markup \with-dimensions #'(0 . 0) #'(0 . 0)
     { \translate #'(-5 . -157) \center-column { \epsfile #X #110 #"logo_marca.eps" } }
     oddFooterMarkup = \markup  { \translate #'(23 . 0) \epsfile #X #50.0 #"LogoPe.eps" }
     evenFooterMarkup = \oddFooterMarkup evenHeaderMarkup = \oddHeaderMarkup
     foot-separation = 0\mm  head-separation = 0\mm
     #(define fonts (make-pango-font-tree
                     "Bookman Old Style"   ; roman (textos normais)
                     "Arial"        ; sans (títulos e cabeçalhos)
                     "Courier New"         ;( typewriter (monoespaçda)
                     (/ staff-height 7)))  % tamanho 7

}

\book {

%-------------------------------------------------------------------------- TÍTULO
\markup { \override #'(font-family . #'sans)
     { \fill-line \bold \fontsize #7 {"Escalas no campo harmônico"} \vspace #1 }
}
%-------------------------------------------------------------------------- Texto 1
\markup \column {
     \justify {
          \vspace #1 
No campo harmônico os graus: 1, 4 e 5, são compostos por escalas maiores. Porém o 5º grau é uma
escala maior com o sétimo grau abaixado.
Vejamos o exemplo na música ''o sol'' com o acréscimo do acorde G
     } \vspace #1
}

% ===================  FRETBOARD 1 ============================================ Fretboard

% ================================================================= Fretboard ======= FIM
%-----------------------------------------------------------------------------------------


  \markup {
  #(fretBAP "A" "" "Maior (Jônico)" "[4ª]" 5.7
     '((6 . 2) (6 . 4)
       (5 . 1) (5 . 2) (5 . 4)
       (4 . 1) (4 . 3) (4 . 4)) 
     '() ) 
" "
  #(fretBAP "E" "7" "Mixolídio" "[6ª]" 5.7
     '((5 . 2) (5 . 4)
       (4 . 1) (4 . 2) (4 . 4)
       (3 . 1) (3 . 2) (3 . 4)) 
     '() )
" "
  #(fretB "G" "" "Maior (Jônico)" "" 5.7
     '((6 . 3) (6 . 5)
       (5 . 2) (5 . 3) (5 . 5)
       (4 . 2) (4 . 4) (4 . 5)) 
     '() )   
 " "
}
  \markup { \vspace #1 }
  \markup {
  #(fretBAP "D" "" "Maior (Jônico)" "[4ª]" 5.7
     '((5 . 2) (5 . 4)
       (4 . 1) (4 . 2) (4 . 4)
       (3 . 1) (3 . 3) (3 . 4)) 
     '() )
" "
  #(fretBAP "D" "" "Lídio" "[4ª]" 5.7
     '((5 . 2) (5 . 4)
       (4 . 1) (4 . 3) (4 . 4)
       (3 . 1) (3 . 3) (3 . 4)) 
     '() )

}
  \markup \column { \justify { \vspace #1
O modo Mixolídio é muito importante e bastante utilizado por pertencer ao segundo grau
de maior importância dentro do campo harmônico. Essa escala possui uma sonoridade
que remete ao Blues e Country; é muito comum no Rock,
 mas, dependendo do estilo musical, a sua presença pode soar um pouco ''brega''. Vamos Ver A Mixolídio:
 }
\vspace #1 }

\markup 
\translate #'(-40 . 0) {  
     \scale #'(1.5 . 1.5) \Bfretboard {
          \overlay \translate #'(-10 . 0) {
               %------------------------------------------------------------------------------ Bolinhas

               \translate #'(76 . 18.8) \with-color #(rgb-color 0 0.6 0) \elilipse
               \translate #'(66 . 18.8) \with-color #(rgb-color 0 0.6 0) \elilipse

               \translate #'(81 . 14.8) \with-color #(rgb-color 0 0.6 0) \elilipse
               \translate #'(76 . 14.8) \with-color #(rgb-color 0 0.6 0) \elilipse
               \translate #'(66 . 14.8) \with-color #(rgb-color 0 0.6 0) \elilipse

               \translate #'(81 . 10.8) \with-color #(rgb-color 0 0.6 0) \elilipse
               \translate #'(76 . 10.8) \with-color #(rgb-color 0 0.6 0) \elilipse
               \translate #'(66 . 10.8) \with-color #(rgb-color 0 0.6 0) \elilipse

               \translate #'(81 . 6.8) \with-color #(rgb-color 0 0.6 0) \elilipse
               \translate #'(71 . 6.8) \with-color #(rgb-color 0 0.6 0) \elilipse
               \translate #'(66 . 6.8) \with-color #(rgb-color 0 0.6 0) \elilipse

               \translate #'(76 . 2.8) \with-color #(rgb-color 0 0.6 0) \elilipse
               \translate #'(66 . 2.8) \with-color #(rgb-color 0 0.6 0) \elilipse
               \translate #'(61 . 2.8) \with-color #(rgb-color 0 0.6 0) \elilipse

               \translate #'(76 . -1) \with-color #(rgb-color 0 0.6 0) \elilipse
               \translate #'(66 . -1) \with-color #(rgb-color 0.6 0.6 0.6) \elilipse


          }
     }
}
                       



}