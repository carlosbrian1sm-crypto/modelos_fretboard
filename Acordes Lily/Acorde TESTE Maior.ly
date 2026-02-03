\version "2.24.4"

% ---------------------------------------------------------------------------------- CIFRA E NOME
KCifraAcorde = "A"
KRestoCifra = " "
KNomeAcorde = "Acorde de La Maior"
%aqui cria um grid para os acidentes ------------------------------------ Grid Acidentes Scheme
#(define (grid->coord col row) (let* (
          ;; limites reais
(x0 -3) (y0 -0.3) (x1 22.5) (y1 15.9)
(cols 5) (rows 19) (width (- x1 x0)) (height (- y1 y0))
(cell-width (/ width cols)) (cell-height (/ height rows))
;; origem no canto inferior esquerdo
(x (+ x0 (* (- col 1) cell-width))) (y (+ y0 (* (- row 1) cell-height)))) (cons x y)))
%------------------------------------------------------------------------------------------------
%------------------------------------------------------------------------------------------------

% aqui se eu quiser usar a pestana invoco essa linha, se não deixo a próxima  --------- PESTANA
   #(define pestana ; segundo ↓          primeiro moveto ↓
   (markup  #:translate '(0 . 21) #:path 0.55 '( (moveto 8.5 1.5) (lineto 28  1.5) )))
   pestana = "" % para usar a PESTANA, comento (%) o início desta linha%Dedos

% dedos -------------------------------------------------------------------------- POSIÇÃO DEDOS
#(define dedoUm '(20 . 14)) #(define dedoDois '(10 . 14))
#(define dedoTres '(15 . 14))
#(define dedoQuatro (markup #:translate '(20 . 7) #:rotate 90 #:override '(thickness . 4)
     #:circle (markup #:fontsize 6 #:bold "4")))
     dedoQuatro = "" % mesmo esquema aqui para ocultar dedo 4
dedum = "4" dedois = "2" detres = "3"
% -------------------------------------------------------------------------------- 
% quais cordas serão tocadas - ● ○  --------------------------------------------- MARCAÇÃO TANGER
qcstMi = "x" qcstLa = "○" qcstRe = "●" qcstSol = "●" qcstSi = "●" qcstmi = "●"

% ------------------------------------------------------------------------------ Notas partitura

#(define acordeSeis
  #{
    \markup \translate #'(-0.5 . 8.5) { \score { \new Staff \with { \magnifyStaff #1.61
\remove "Time_signature_engraver" \omit Stem \omit Beam \omit Flag }
 {  \override Score.SpacingSpanner.spacing-increment = #3
          <<
            { \once \override NoteColumn.force-hshift = #-1.5      e } 
            \\ { \once \override NoteColumn.force-hshift = #0.8    a }
            \\ { \once \override NoteColumn.force-hshift = #3.1    e' }
            \\ { \once \override NoteColumn.force-hshift = #5.4    a' }
            \\ { \once \override NoteColumn.force-hshift = #7.7    c'' }
            \\ { \once \override NoteColumn.force-hshift = #10     c''' }
 >>}}}#})
% -------------------------------------------------------------------------------- 

% bcMi = Batton corda Mi -- alinhar a corda com a nota da partitura  --------- TAMANHO DA CORDA
% corda nula é tamanho 20
#(define bcMi 20) #(define bcLa 3) #(define bcRe 7)
#(define bcSol 10) #(define bcSi 11) #(define bcmi 13)

% -------------------------------------------------------------------------------- 
%----------------------------------------------------------------------------- Acidentes e EXTRA
%------------ configurações das coordenadas do grid
#(define-markup-command (grid-translate layout props pos arg)
   (pair? markup?) (let* ((col (car pos))(row (cdr pos))(coord (grid->coord col row))
(x (car coord))(y (cdr coord)) (stencil (interpret-markup layout props arg)))
     (ly:stencil-translate stencil (cons x y))))

% colocar acidentes nas notas ou alguma informação de texto
% para fora dos acidentes é necessário usar formatação do ExtraSete
% lembrete: segundo número é partitura => dó-6 mi-8 sol-10 dó-13 mi-15 sol-17
% acidentes começam em 1 . 1 e terminam em 6 . 20     ♭  ♯ ♭
#(define extraum     (markup #:grid-translate '(1 . 1) (markup #:fontsize 4 #:bold "")))
#(define extradois   (markup #:grid-translate '(2 . 4) (markup #:fontsize 4 #:bold "")))
#(define extratres   (markup #:grid-translate '(3 . 8) (markup #:fontsize 4 #:bold "")))
#(define extraquatro (markup #:grid-translate '(4 . 11) (markup #:fontsize 4 #:bold "")))
#(define extracinco  (markup #:grid-translate '(5 . 13) (markup #:fontsize 4 #:bold "♯")))
#(define extraseis   (markup #:grid-translate '(6 . 20) (markup #:fontsize 4 #:bold "")))
 
% Se quiser usar mais extras é só criar os "define" aqui
#(define extrasete (markup #:translate '(22 . 12.3)
                      ; #:rotate 90 #:override '(thickness . 4) #:circle
                      (markup #:fontsize 4 #:bold "")))
%-----------------------------------------------------------------------------------FIM EXTRA


\include "SASHATT.ly"

