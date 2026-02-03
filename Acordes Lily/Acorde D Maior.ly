\version "2.24.4"

% ---------------------------------------------------------------------------------- CIFRA E NOME
KCifraAcorde = "D"
KRestoCifra = " "
KNomeAcorde = "Acorde de Ré Maior"

% aqui se eu quiser usar a pestana invoco essa linha, se não deixo a próxima  --------- PESTANA
   #(define pestana ; segundo ↓          primeiro moveto ↓
   (markup  #:translate '(0 . 21) #:path 0.55 '( (moveto 8.5 1.5) (lineto 28  1.5) )))
   pestana = "" % para usar a PESTANA, comento (%) o início desta linha%Dedos

% dedos -------------------------------------------------------------------------- POSIÇÃO DEDOS
#(define dedoUm '(15 . 21)) #(define dedoDois '(25 . 21))
#(define dedoTres '(20 . 14))
#(define dedoQuatro (markup #:translate '(20 . 7) #:rotate 90 #:override '(thickness . 4)
     #:circle (markup #:fontsize 6 #:bold "4")))
     dedoQuatro = "" % mesmo esquema aqui para ocultar dedo 4
dedum = "1" dedois = "2" detres = "3"
% -------------------------------------------------------------------------------- 
% quais cordas serão tocadas - ● ○  --------------------------------------------- MARCAÇÃO TANGER
qcstMi = "x" qcstLa = "x" qcstRe = "○" qcstSol = "●" qcstSi = "●" qcstmi = "●"

% ------------------------------------------------------------------------------ Notas partitura

#(define acordeSeis
  #{
    \markup \translate #'(-0.5 . 8.5) { \score { \new Staff \with { \magnifyStaff #1.61
\remove "Time_signature_engraver" \omit Stem \omit Beam \omit Flag }
 {  \override Score.SpacingSpanner.spacing-increment = #3
          <<
            { \once \override NoteColumn.force-hshift = #-1.5    \hideNotes  f, } 
            \\ { \once \override NoteColumn.force-hshift = #0.8  \hideNotes  a }
            \\ { \once \override NoteColumn.force-hshift = #3.1    d' }
            \\ { \once \override NoteColumn.force-hshift = #5.4    a' }
            \\ { \once \override NoteColumn.force-hshift = #7.7    d'' }
            \\ { \once \override NoteColumn.force-hshift = #10     f'' }
 >>}}}#})
% -------------------------------------------------------------------------------- 

% bcMi = Batton corda Mi -- alinhar a corda com a nota da partitura  --------- TAMANHO DA CORDA
% corda nula é tamanho 20
#(define bcMi 20) #(define bcLa 20) #(define bcRe 6)
#(define bcSol 10) #(define bcSi 11) #(define bcmi 13)

% -------------------------------------------------------------------------------- 
%----------------------------------------------------------------------------- Acidentes e EXTRA
%colocar acidentes nas notas ou alguma informação de texto
#(define extraum (markup #:translate '(7 . 6)
                      ; #:rotate 90 #:override '(thickness . 4) #:circle
                      (markup #:fontsize 4 #:bold "")))
#(define extradois (markup #:translate '(22.5 . 12.2)
                      ; #:rotate 90 #:override '(thickness . 4) #:circle
                      (markup #:fontsize 4 #:bold "#")))

 extratres = "" extraquatro = "" extracinco = "" extraseis = ""
 
% Se quiser usar mais extras é só criar os "define" aqui
#(define extrasete (markup #:translate '(22 . 12.3)
                      ; #:rotate 90 #:override '(thickness . 4) #:circle
                      (markup #:fontsize 4 #:bold "")))
%-----------------------------------------------------------------------------------FIM EXTRA


\include "SASHATT.ly"

