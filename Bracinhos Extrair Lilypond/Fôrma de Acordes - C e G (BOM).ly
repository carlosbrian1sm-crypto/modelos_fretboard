\version "2.24.4"
#(set-default-paper-size '(cons (* 50.16 cm) (* 22.17 cm)))
#(set-global-staff-size 80)
\paper { top-margin = -7\mm bottom-margin = 0\mm left-margin = 8.5\mm right-margin = 0\mm
  oddHeaderMarkup = \markup \with-dimensions #'(0 . 0) #'(0 . 0) 
      { \translate #'(-5 . -157) \center-column { "" } }
  oddFooterMarkup = \markup  {"" }
evenFooterMarkup = \oddFooterMarkup evenHeaderMarkup = \oddHeaderMarkup
foot-separation = 0\mm  head-separation = 0\mm


#(define fonts (make-pango-font-tree
      "Arial"    ; roman (textos normais)
      "Arial"        ; sans (títulos e cabeçalhos)
      "Courier New"         ;( typewriter (monoespaçda) 
      (/ staff-height 7.8)))  % tamanho 7 

}


#(define-markup-command (neutrao layout props text) (markup?)
   (interpret-markup layout props
     #{ \markup \with-color #(rgb-color 0 0 0) #text #}))

#(define-markup-command (elilipse layout props) ()
   (interpret-markup layout props
     #{
       \markup
       \translate #'(1.5 . 1.3)
       \scale #'(0.235 . 0.16)
       \overlay {
         \path #1
           #'(
              (moveto 10 0)

              (curveto 10  -5.5228   5.5228 -10   0 -10)
              (curveto -5.5228 -10  -10 -5.5228  -10 0)
              (curveto -10 5.5228  -5.5228 10   0 10)
              (curveto 5.5228 10   10 5.5228   10 0)

              (closepath)
            )
       }
     #}))


%
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%   BRACINHO DE VIO/GUI  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% ============================================================================
% ============================  ALTERADOR  ===========================================  ALTERADOR =======
       % ==========================================================
 
 
    notado = \markup  \halign #-0.9 \raise #0.5  \fontsize #1 \bold { "Dó" } %   DÓ
    notados = \markup \halign #-0.7 \raise #0.5 \fontsize #-0.1 \bold \neutrao { "Dó#" }
    notare = \markup \halign #-0.9 \raise #0.5 \fontsize #1 \bold { "Ré" }   %   RÉ
    notares = \markup \halign #-0.7 \raise #0.5 \fontsize #-0.1 \bold \neutrao { "Ré#" }
    notami = \markup \halign #-1 \raise #0.5 \fontsize #1 \bold { "Mi" }  %   MI
    notafa = \markup \halign #-0.95 \raise #0.5 \fontsize #1 \bold { "Fa" }   %   FA
    notafas = \markup \halign #-0.75 \raise #0.5 \fontsize#-0.1 \bold \neutrao { "Fa#" }
    notasol = \markup \halign #-0.8 \raise #0.5 \fontsize #1 \bold { "Sol" }  %   SOL
    notasols = \markup \halign #-0.63 \raise #0.5 \fontsize #-0.5 \bold \neutrao { "Sol#" }
    notala = \markup \halign #-0.9 \raise #0.5 \fontsize #1 \bold { "La" }   %   LA
    notalas = \markup \halign #-0.7 \raise #0.5 \fontsize #-0.1 \bold \neutrao { "La#" }
    notasi = \markup \halign #-1.1 \raise #0.5 \fontsize #1 \bold { "Si" }   %   SI

    
mark = \markup { \override #'(font-name . "Book Antiqua Bold")
                  \fontsize #5 { "." } }  %   SI
  %                                                    "𒊹" "Ｏ" "Ｏ" "⦿"  "◌"       
% -------------------------------------------------------------------------------------- 
% ---------------------------------------------------------- FUNDOS --------------------

\markup { \overlay {  
      
      \with-color #(rgb-color 0.7 0.7 0.7) \filled-box #'(-1.2 . 70.2) #'(-5.5 . 26) #5 %GREEN
      \translate #'(1 . -1) { \with-color #(rgb-color 0.99 0.99 0.99) \filled-box #'(0 . 67) #'(-2.4 . 25) #4 }
      
% ======================================================================================  INÍCIO  ======
% ======================================================================================================

     \translate #'(-27.7 . -1.2) {
     
%========  NOME CORDAS  =======================================
 \with-color #(rgb-color 0.5 0.5 0.5) {     
 \translate #'(92 . 19) \notami %{MI%} \translate #'(92 . 15) \notala %{LA%} \translate #'(92 . 11) \notare %{RÉ%}
 \translate #'(92 . 7)  \notasol %{SOL%} \translate #'(92 . 3)  \notasi %{SI%} \translate #'(92 . -1) \notami %{MI%}
 }
 % ==========================================================
 % ====================  FRETBOARD  =========================
 %===================================================================================== FRETBOARD =====
    %=== Marcações ===
%    \path #0.3 #'((moveto 0 0) (lineto 90 0) (lineto 90 20) (lineto 0 20) (closepath))
 
 \with-color #(rgb-color 0.6 0.6 0.6) {                                            %início da cor cinza para fretboard
    \translate #'(76.8 . 9.8) \mark    \translate #'(66.8 . 9.8) \mark
    \translate #'(56.8 . 9.8) \mark    \translate #'(46.8 . 9.8) \mark
    \translate #'(31.8 . 5.8) \mark \translate #'(31.8 . 13.8) \mark
 

    %===== CORDAS =====
    \path #0.3 #'((moveto 29.2 0)  (lineto 90 0))   % corda 1 (y = 0)
    \path #0.3 #'((moveto 29.2 4)  (lineto 90 4))   % corda 2
    \path #0.3 #'((moveto 29.2 8)  (lineto 90 8))   % corda 3
    \path #0.3 #'((moveto 29.2 12) (lineto 90 12))  % corda 4
    \path #0.3 #'((moveto 29.2 16) (lineto 90 16))  % corda 5
    \path #0.3 #'((moveto 29.2 20) (lineto 90 20)) % corda 6 (opcional visual)

    %===== NUT =====
    \path #0.8 #'((moveto 90.3 0.3) (lineto 90.3 19.7))

    %===== TRASTES =====
    \path #0.3 #'((moveto 85 0) (lineto 85 20))    \path #0.3 #'((moveto 80 0) (lineto 80 20)) % 1 e 2
    \path #0.3 #'((moveto 75 0) (lineto 75 20))    \path #0.3 #'((moveto 70 0) (lineto 70 20)) % 3 e 4
    \path #0.3 #'((moveto 65 0) (lineto 65 20))    \path #0.3 #'((moveto 60 0) (lineto 60 20)) % 5 e 6
    \path #0.3 #'((moveto 55 0) (lineto 55 20))    \path #0.3 #'((moveto 50 0) (lineto 50 20)) % 7 e 8
    \path #0.3 #'((moveto 45 0) (lineto 45 20))    \path #0.3 #'((moveto 40 0) (lineto 40 20)) % 9 e 10
    \path #0.3 #'((moveto 35 0) (lineto 35 20))    \path #0.3 #'((moveto 30 0) (lineto 30 20)) % 11 e 12
    
 }                                                                                     %fim da cor cinza para fretboard
     
    %=== casas numeredas ===
  \with-color #(rgb-color 0.5 0.5 0.5) \fontsize #-4 \translate #'(0.7 . 0) {
    \translate #'(75.5 . 23) \bold "[3ª]"    \translate #'(65.5 . 23) \bold "[5ª]"
    \translate #'(55.5 . 23) \bold "[7ª]"    \translate #'(30 . 23) \bold "[12ª]" }
          % ==========================================================
          % ====================  POSIÇÃO O  =========================
%=====================================================================================     POSIÇÃO O    =====    
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| Mi 1 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
   \with-color #(rgb-color 0 0 0) {
   \translate #'(86 . -1) \notafa \translate #'(81 . -1) \notafas \translate #'(76 . -1) \notasol 
   \translate #'(71 . -1) \notasols \translate #'(66 . -1)\notala \translate #'(61 . -1)\notalas
   \translate#'(56 . -1)\notasi \translate #'(51 . -1)\notado \translate #'(46 . -1)\notados
   \translate #'(41 . -1) \notare \translate #'(36 . -1) \notares \translate #'(31 . -1) \notami
  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| si 2 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    \translate #'(86 . 2.8) \notado \translate #'(81 . 2.8) \notados \translate #'(76 . 2.8) \notare
    \translate #'(71 . 2.8) \notares \translate #'(66 . 2.8) \notami \translate #'(61 . 2.8) \notafa
    \translate #'(56 . 2.8) \notafas \translate #'(51 . 2.8) \notasol \translate #'(46 . 2.8) \notasols
    \translate #'(41 . 2.8) \notala \translate #'(36 . 2.8) \notalas \translate #'(31 . 2.8) \notasi
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| sol 3 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    \translate #'(86 . 6.8) \notasols \translate #'(81 . 6.8) \notala \translate #'(76 . 6.8) \notalas
    \translate #'(71 . 6.8) \notasi \translate #'(66 . 6.8) \notado \translate #'(61 . 6.8) \notados
    \translate #'(56 . 6.8) \notare \translate #'(51 . 6.8) \notares \translate #'(46 . 6.8) \notami
    \translate #'(41 . 6.8) \notafa \translate #'(36 . 6.8) \notafas \translate #'(31 . 6.8) \notasol
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| ré 4 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    \translate #'(86 . 10.8) \notares \translate #'(81 . 10.8) \notami \translate #'(76 . 10.8) \notafa
    \translate #'(71 . 10.8) \notafas \translate #'(66 . 10.8) \notasol \translate #'(61 . 10.8) \notasols
    \translate #'(56 . 10.8) \notala \translate #'(51 . 10.8) \notalas \translate #'(46 . 10.8) \notasi
    \translate #'(41 . 10.8) \notado \translate #'(36 . 10.8) \notados \translate #'(31 . 10.8) \notare
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| la 5 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    \translate #'(86 . 14.8) \notalas  \translate #'(81 . 14.8)\notasi  \translate #'(76 . 14.8) \notado
    \translate #'(71 . 14.8) \notados  \translate #'(66 . 14.8) \notare  \translate #'(61 . 14.8) \notares
    \translate #'(56 . 14.8) \notami  \translate #'(51 . 14.8) \notafa  \translate #'(46 . 14.8) \notafas
    \translate #'(41 . 14.8) \notasol  \translate #'(36 . 14.8) \notasols  \translate #'(31 . 14.8) \notala
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| mi 6 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    \translate #'(86 . 18.8) \notafa  \translate #'(81 . 18.8) \notafas  \translate #'(76 . 18.8) \notasol
    \translate #'(71 . 18.8) \notasols  \translate #'(66 . 18.8) \notala  \translate #'(61 . 18.8) \notalas
    \translate #'(56 . 18.8) \notasi  \translate #'(51 . 18.8) \notado  \translate #'(46 . 18.8) \notados
    \translate #'(41 . 18.8) \notare  \translate #'(36 . 18.8) \notares  \translate #'(31 . 18.8) \notami
   
    %____________________________________________________________________________________________
   
% ===================== ACORDE DE C - DÓ =======================================
    
     %{
    \translate #'(76 . 14.8) \with-color #(rgb-color 0 0.6 0) \elilipse
    \translate #'(81 . 10.8) \with-color #(rgb-color 0 0.6 0) \elilipse    
    \translate #'(91.8 . 6.8) \with-color #(rgb-color 0 0.6 0) \elilipse
    \translate #'(86 . 2.8) \with-color #(rgb-color 0 0.6 0) \elilipse
    \translate #'(91.8 . -1) \with-color #(rgb-color 0 0.6 0) \elilipse
     %}

% ===================== ACORDE DE G - SOL =======================================
     %{
    \translate #'(76 . 18.8) \with-color #(rgb-color 0 0.6 0) \elilipse
    \translate #'(81 . 14.8) \with-color #(rgb-color 0 0.6 0) \elilipse
    \translate #'(91.8 . 10.8) \with-color #(rgb-color 0 0.6 0) \elilipse    
    \translate #'(91.8 . 6.8) \with-color #(rgb-color 0 0.6 0) \elilipse
    \translate #'(91.8 . 2.8) \with-color #(rgb-color 0 0.6 0) \elilipse
    \translate #'(76 . -1) \with-color #(rgb-color 0 0.6 0) \elilipse
     %}
  
}  } } }
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%        FIM       %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%======   FIM   =====
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
