\version "2.24.4"
#(set-default-paper-size '(cons (* 35.1 cm) (* 60 cm)))
#(set-global-staff-size 100)
\paper { top-margin = -8.5\mm bottom-margin = 0\mm left-margin = 0\mm right-margin = 0\mm
  oddFooterMarkup = \markup  {""}
#(define fonts (make-pango-font-tree
      "Bookman Old Style"   ; roman (textos normais)
      "Book Antiqua"        ; sans (títulos e cabeçalhos)
      "Courier New"         ;( typewriter (monoespaçda) 
      (/ staff-height 7)))  % tamanho 7 

}


% bcMi = Batton corda Mi -- alinhar a corda com a nota da partitura
#(define bcMi 0) #(define bcLa 5) #(define bcRe 8)
#(define bcSol 10) #(define bcSi 11) #(define bcmi 15)

KCifraAcorde = "cifra"
KNomeAcorde = "nome"
% quais cordas serão tocadas - ● ○
qcstMi = "x" qcstLa = "x" qcstRe = "○" qcstSol = "●" qcstSi = "●" qcstmi = "●"

% aqui se eu quiser usar a pestana invoco essa linha, se não deixo a próxima

   #(define pestana
   (markup  #:translate '(0 . 28) #:path 0.55 '( (moveto 3.5 1.5) (lineto 28  1.5) )))
   pestana = "" % para usar a PESTANA, comento (%) o início desta linha%Dedos

% dedos
#(define dedoUm '(0 . 28)) #(define dedoDois '(15 . 28))
#(define dedoTres '(10 . 14))
#(define dedoQuatro (markup #:translate '(10 . 28) #:rotate 90 #:override '(thickness . 4)
     #:circle (markup #:fontsize 6 #:bold "4")))
     dedoQuatro = "" % mesmo esquema aqui para ocultar dedo 4
dedum = "1" dedois = "2" detres = "3"


% ---------------------------------  FUNDO  -------------------------------------------

\markup \with-color #(rgb-color 0 0 0) { \translate #'(0 . 0) \overlay {
     
   \with-color #(rgb-color 0.7 0.7 0.7) \filled-box #'(0 . 40) #'(-4.5 . 63.8) #5
   \with-color #(rgb-color 0.99 0.99 0.99) \filled-box #'(2 . 38) #'(-2.5 . 61.8) #5
       
% ---------------------------------  Grade  -------------------------------------------

\translate #'(9.7 . -1) \scale #'(0.95 . 0.95)  { % ------------------ Translate FretBoard

%                ================== Nome =================

\translate #'(12.5 . 60.5) { \center-align \concat {\fontsize #'7  \bold 
                                             \KCifraAcorde

                                                           } }  %   <----- Cifra do Acorde
         
\translate #'(12.5 . 57) { \fontsize #'2 \center-align \KNomeAcorde }  % <----- Nome do Acorde

%==============================   CASAS  ==================================

\with-color #(rgb-color 0.6 0.6 0.6) {

  \with-color #(rgb-color 1 0 1) {           % LINHA ROSA - régua de medição
       %    \path #0.2 #'((moveto 0 18)  (lineto 25.5 18))
        %   \path #0.2 #'((moveto 0 0)  (lineto 25.5 0))   % corda 1 (y = 0)
                         }

    \path #0.2 #'((moveto 0 56)  (lineto 25.5 56))
    \path #0.2 #'((moveto 0 55)  (lineto 25.5 55))
    \path #0.2 #'((moveto 0 48)  (lineto 25.5 48))
    \path #0.2 #'((moveto 0 41)  (lineto 25.5 41))    
    \path #0.2 #'((moveto 0 34)  (lineto 25.5 34)) 
    \path #0.2 #'((moveto 0 27)  (lineto 25.5 27))
    \path #0.2 #'((moveto 0 20)  (lineto 25.5 20))



% --------------  Cordas ----------------------------- % 0 - 10 - 18
%       mecher só com esse aqui ↓

    \path #0.2 #`((moveto 0     ,bcMi) (lineto 0 56))       % Mi 6  
    \path #0.2 #`((moveto 5.1   ,bcLa) (lineto 5.1 56))     % La 5
    \path #0.2 #`((moveto 10.2  ,bcRe) (lineto 10.2 56))    % Ré 4
    
    \path #0.2 #`((moveto 15.3  ,bcSol) (lineto 15.2 56))   % Sol 3
    \path #0.2 #`((moveto 20.4  ,bcSi) (lineto 20.4 56))    % Si 2
    \path #0.2 #`((moveto 25.5  ,bcmi) (lineto 25.5 56))   % Mi 1
    
       
} %------------------------------------------ Cor cinza das linhas

% -------------- CORDAS A TOCAR -------------------------------- ● ○

\translate #'(0 . 17.5) {
     \with-color #(rgb-color 0 0 0) \fontsize #'7
     \override #'(font-name . "arial")  { 
\translate #'(0 . 0) \center-align \qcstMi \translate #'(5.1 . 0) \center-align \qcstLa
\translate #'(10.2 . 0) \center-align \qcstRe \translate #'(15.3 . 0) \center-align \qcstSol 
\translate #'(20.4 . 0) \center-align \qcstSi \translate #'(25.5 . 0) \center-align \qcstmi
     } }
% ==============================   Dedos  ================================== - - - - - DEDOS
%---------------------------------------------------------------------------

\translate #'(-1.2 . 22) {  % - CASA de 7 em 7 - CORDA de 5 em 5 (25 . 28) Mi Prima

%    P E S T A N A 
  \pestana
%    N Ú M E R O   D O S   D E D O S

      \translate #dedoUm \rotate #'90 {  \override #'(thickness . 4)
                                    \circle  { \fontsize #'6 \bold \dedum }}
      \translate #dedoDois \rotate #'90 {  \override #'(thickness . 4)
                                    \circle  { \fontsize #'6 \bold \dedois}}
      \translate #dedoTres \rotate #'90 {  \override #'(thickness . 4)
                                    \circle  { \fontsize #'6 \bold \detres}}

      \dedoQuatro
     } %------------------------------------------- Translate Dedos

}}}