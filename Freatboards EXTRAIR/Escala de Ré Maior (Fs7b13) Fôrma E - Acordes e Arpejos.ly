\version "2.24.4"

\paper { top-margin = 8\mm bottom-margin = 7\mm left-margin = 18\mm right-margin = 18\mm
  oddHeaderMarkup = \markup \with-dimensions #'(0 . 0) #'(0 . 0) 
      { \translate #'(-5 . -157) \center-column { \epsfile #X #110 #"logo_marca.eps" } }
  oddFooterMarkup = \markup  { \translate #'(23 . 0) \epsfile #X #50.0 #"LogoPe.eps" }
evenFooterMarkup = \oddFooterMarkup evenHeaderMarkup = \oddHeaderMarkup
foot-separation = 0\mm  head-separation = 0\mm
#(define fonts (make-pango-font-tree
      "Bookman Old Style"   ; roman (textos normais)
      "Book Antiqua"        ; sans (títulos e cabeçalhos)
      "Courier New"         ;( typewriter (monoespaçda) 
      (/ staff-height 7)))  % tamanho 7 
}
%-----------------------------------------------------------------------------
#(define (fretfret diagram-data)
  (markup

    #:override '(size . 1.8)
    #:override
      '(fret-diagram-details .
        ((orientation . landscape)
         (number-type . arabic-orginal)
         (dot-label-font-mag . 0.9)
         (fret-label-vertical-offset . -0.5)
         (finger-code . in-dot)
         (fret-label-font-mag . 0.6)
         (label-dir . -1)
         
         (mute-string . "X")
         (xo-font-magnification . 0.4)
         (xo-padding . 0.3)))
    (#:fret-diagram-verbose diagram-data)))
%------------------------------------------------------------------------------


arwa = \markup {
  \overlay {
    % Linha (você pode editar as coordenadas do vetor)
    \path #0.2 #'((moveto 3 32) (lineto 63 22))

    % Cabeça da flecha (editável manualmente)
    % Você pode mover, rotacionar e escalar à vontade
    \translate #'(64 . 22.1)       % posição da cabeça
    \rotate #-18                 % ângulo da seta (em graus)
    \scale #'(3 . 2)        % escala (aumente/diminua o tamanho)
    \arrow-head #X #RIGHT ##t   % direção base (X ou Y, RIGHT/LEFT/UP/DOWN)
  }
}
arwb = \markup {
  \overlay {
    % Linha (você pode editar as coordenadas do vetor)
    \translate #'(3 . 2)
    \draw-line #'(12 . 6)

    % Cabeça da flecha (editável manualmente)
    % Você pode mover, rotacionar e escalar à vontade
    \translate #'(15 . 8)       % posição da cabeça
    \rotate #29                 % ângulo da seta (em graus)
    \scale #'(1.2 . 1.2)        % escala (aumente/diminua o tamanho)
    \arrow-head #X #RIGHT ##t   % direção base (X ou Y, RIGHT/LEFT/UP/DOWN)
  }
}

   
% ==========================================================
 % ====================   TITULO  =========================
 % ==========================================================
  \markup { \override #'(font-name . "Book Antiqua Bold")
   %{se colocar "\column" aqui dentro, as palavras ficarão empilhadas%} 
    { 
      \fill-line \bold \fontsize #6 {"Escala de Ré Maior"}
      \vspace #0 %esse espace está para atrás do título.
    }
  }
  
  %---------------------------------------------------------  FAZER NEW STAFF AQUI

\markup \column \with-color #(rgb-color 0 0 0) { \justify { \vspace #2
     "" 
                  }{ \vspace #0
                  } \score {  
              
                  \new Staff  \with {
    
 %   \remove "Staff_symbol_engraver" \remove "Clef_engraver"
   \remove "Time_signature_engraver"
  
  %  \hideNotes
     }          
         \relative c'     { \override Score.SpacingSpanner.spacing-increment = #8
% \override TextScript.fret-diagram-details.orientation = #'landscape  %---- LANDSCAP FRETBOARD  

             \time 7/4
           d e fis g a b cis \bar "|." }
                  \layout {indent = 3}} 
\vspace #1 } 

%
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%   BRACINHO DE VIO/GUI  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% ============================================================================
% ============================  ALTERADOR  ==============================  ALTERADOR =======
       % ==========================================================
 
 
    notado = \markup  \halign #-0.7 \raise #0.3  \fontsize #1 \with-color #black { "" } %   DÓ
    notados = \markup \halign #-0.6 \raise #0.3 \fontsize #1 \with-color #black { "Dó#" }
    notare = \markup \halign #-0.8 \raise #0.3 \fontsize #2.5 \bold \with-color #blue { "Ré" }   %   RÉ
    notares = \markup \halign #-0.6 \raise #0.3 \fontsize #1 \with-color #black { "" }
    notami = \markup \halign #-0.8 \raise #0.3 \fontsize #1 \with-color #black { "Mi" }  %   MI
    notafa = \markup \halign #-0.6 \raise #0.3 \fontsize #1 \with-color #black { "" }   %   FA
    notafas = \markup \halign #-0.6 \raise #0.3 \fontsize #2  \with-color #black { "Fa#" }
    notasol = \markup \halign #-0.8 \raise #0.3 \fontsize #1 \with-color #black { "Sol" }  %   SOL
    notasols = \markup \halign #-0.6 \raise #0.3 \fontsize #1  \with-color #black { "" }
    notala = \markup \halign #-0.9 \raise #0.3 \fontsize #1  \with-color #black { "La" }   %   LA
    notalas = \markup \halign #-0.8 \raise #0.3 \fontsize #1 \with-color #black { "" }
    notasi = \markup \halign #-1.1 \raise #0.3 \fontsize #1 \with-color #black { "Si" }   %   SI

    
mark = \markup \fontsize #6 { "." }   %   SI
  %                                                    "𒊹" "Ｏ" "Ｏ" "⦿"  "◌"       
% =============================================================================  INÍCIO  ======   

\markup \with-color #(rgb-color 0 0 0) { \translate #'(0 . 0) \overlay { 
     
 %    \with-color #(rgb-color 0.99 0.99 0.9) \filled-box #'(-2 . 97) #'(-2 . 27) #3

% --------------------------------------------------------------------------------
\translate #'(0 . 28) { \score {  
              
                  \new Staff  \with { 
    
    \remove "Staff_symbol_engraver" \remove "Clef_engraver"
    \remove "Time_signature_engraver" \remove "Bar_number_engraver"
    \hideNotes
     }          
         \relative c''     { \override Score.SpacingSpanner.spacing-increment = #8
% \override TextScript.fret-diagram-details.orientation = #'landscape  %---- LANDSCAP FRETBOARD                                
            
           c^\markup { \column {
  \bold \concat { " " \raise #1 {\fontsize #2 {D} \fontsize #-2 \raise #1 "Maj7"}}
             \translate #'(1 . 0) #(fretfret
               '((mute 6)
                 (place-fret 5 5 1 blue)
                 (place-fret 4 7 3)
                 (place-fret 3 6 2)
                 (place-fret 2 7 4)
                 (mute 1))) } } % ----------------------- Markup nota^
           
           c^\markup { \column {
  \bold \concat { " " \raise #1 {\fontsize #2 {E} \fontsize #-2 \raise #1 "m7"}}
                \translate #'(1 . 0) #(fretfret
               '((mute 6)
                 (place-fret 5 7 2 blue)
                 (place-fret 4 5 1)
                 (place-fret 3 7 3)
                 (place-fret 2 5 1)
                 (place-fret 1 7 4)
                 (barre 4 2 5))) } } % ----------------------- Markup nota^
           
           c^\markup {\column {
  \bold \concat { " " \raise #0.5 {\fontsize #2 {F} \fontsize #-2 \raise #1 "#m7"}}
                \translate #'(1 . 0) #(fretfret 
                           '((mute 6)(mute 5)
                             (place-fret 4 4 1 blue)
                             (place-fret 3 6 4) 
                             (place-fret 2 5 2) 
                             (place-fret 1 5 3)))  } } % ----------------------- Markup nota^
           
    c^\markup { \column {
  \bold \concat { " " \raise #1 {\fontsize #2 {G} \fontsize #-2 \raise #1 "Maj7"}}
         \translate #'(1 . 0) #(fretfret
               '((mute 6)(mute 5)
                             (place-fret 4 5 1 blue)
                             (place-fret 3 7 2) 
                             (place-fret 2 7 4 ) 
                             (place-fret 1 7 3))) } } % ----------------------- Markup nota^
    
    c^\markup { \column {
  \bold \concat { " " \raise #1 {\fontsize #2 {A} \fontsize #-2 \raise #1 "7"}}
         \translate #'(2 . 0)  #(fretfret
                           '((place-fret 6 5 1 blue)
                             (place-fret 5 7 3) 
                             (place-fret 4 5 1)
                             (place-fret 3 6 2) 
                             (place-fret 2 8 4)
                             (place-fret 1 5 1)
                             (barre 6 4 5) (barre 4 1 5))) } } % ----------------------- Markup nota^
    
    c^\markup {  \column {
  \bold \concat { " " \raise #0.8 {\fontsize #2 {B} \fontsize #-2 \raise #1 "m7"}}
         \translate #'(1 . 0) #(fretfret
               '((place-fret 6 7 2 blue)
                             (mute 5) 
                             (mute 4)
                             (place-fret 3 7 3) 
                             (place-fret 2 7 4)
                             (place-fret 1 5 1))) } } % ----------------------- Markup nota^
    
        c^\markup { \column {
  \bold \concat { " " \raise #1 {\fontsize #2 {C} \fontsize #-2 \raise #1 "#ø"}}
             \translate #'(1 . 0) #(fretfret
               '((mute 6)
                 (place-fret 5 4 1 blue)
                 (place-fret 4 5 3)
                 (place-fret 3 4 2)
                 (place-fret 2 5 4)
                 (mute 1))) } } % ----------------------- Markup nota^
    
    
          } %-----------------------------------------------------------Relative                      
    \layout { indent = 5}   } 
     }

% --------------------------------------------------------------------------------

\translate #'(0 . -30) { \score {  
              
                  \new Staff  \with {  
    
    \remove "Staff_symbol_engraver" \remove "Clef_engraver"
    \remove "Time_signature_engraver" \remove "Bar_number_engraver"
    \hideNotes
     }          
         \relative c''     { \override Score.SpacingSpanner.spacing-increment = #8
% \override TextScript.fret-diagram-details.orientation = #'landscape  %---- LANDSCAP FRETBOARD                                
           
           c^\markup { \translate #'(5 . 0) { 
     
      \override #'(size . 3) { 
        \override #'(fret-diagram-details . (
                                                 
                                                 
                     (orientation . landscape)
                     (number-type . roman-lower)
                     (dot-label-font-mag . 0.9)
                              (fret-label-vertical-offset . -0.5)
                     (finger-code . in-dot)
                     (fret-label-font-mag . 0.6)
                     (fret-label-vertical-offset . 0)
                     (label-dir . -1)
                     (mute-string . "X")
                     (xo-font-magnification . 0.4)
                     (xo-padding . 0.3))) {
    \fret-diagram-verbose #'((place-fret 6 5 2)
                             (place-fret 5 4 1)(place-fret 5 5 2 blue) 
                             (place-fret 4 4 1) (place-fret 4 7 "4 3")
                             (place-fret 3 6 "3 1") (place-fret 3 7 "4 2" blue)
                             (place-fret 2 7 "4 3") 
                             (place-fret 1 5 "2 1") 
                                   
                           ; (  barre 5 1 3)
                                   )  } } }   }
           ^\markup \bold \concat { " " \raise #1.5 {\fontsize #4 {D} \fontsize #-1 \raise #1 "Maj7"} }%------ Markup nota^
           c c^\markup { \translate #'(5 . 0) { 
     
      \override #'(size . 3) { 
        \override #'(fret-diagram-details . (
                                                 
                                                 
                     (orientation . landscape)
                     (number-type . roman-lower)
                     (dot-label-font-mag . 0.9)
                              (fret-label-vertical-offset . -0.5)
                     (finger-code . in-dot)
                     (fret-label-font-mag . 0.6)
                     (fret-label-vertical-offset . 0)
                     (label-dir . -1)
                     (mute-string . "X")
                     (xo-font-magnification . 0.4)
                     (xo-padding . 0.3))) {
    \fret-diagram-verbose #'((place-fret 6 7 4 ) 
                             (place-fret 5 5 2) (place-fret 5 7 4 blue) 
                             (place-fret 4 5 2) 
                             (place-fret 3 4 1) (place-fret 3 7 4) 
                             (place-fret 2 5 1 blue) (place-fret 2 8 4)
                              (place-fret 1 7 3) 
                                   
                           ; (  barre 5 1 3)
                                   )  } } }   }
           ^\markup \bold \concat { " " \raise #1.5 {\fontsize #4 {E} \fontsize #-1 \raise #1 "m7"}}% ---- Markup nota^
          c c^\markup { \translate #'(5 . 0) { 
     
      \override #'(size . 3) { 
        \override #'(fret-diagram-details . (
                                                 
                                                 
                     (orientation . landscape)
                     (number-type . roman-lower)
                     (dot-label-font-mag . 0.9)
                              (fret-label-vertical-offset . -0.5)
                     (finger-code . in-dot)
                     (fret-label-font-mag . 0.6)
                     (fret-label-vertical-offset . 0)
                     (label-dir . -1)
                     (mute-string . "X")
                     (xo-font-magnification . 0.4)
                     (xo-padding . 0.3))) {
    \fret-diagram-verbose #'((place-fret 6 5 2) 
                             (place-fret 5 4 1) (place-fret 5 7 4)
                             (place-fret 4 4 1 blue) (place-fret 4 7 4)
                             (place-fret 3 6 3) 
                             (place-fret 2 5 2) (place-fret 2 7 4 blue)
                             (place-fret 1 5 2)
                                   
                           ; (  barre 5 1 3)
                                   )  } } }   } 
           ^\markup  \bold \concat { " " \raise #1.5 { \fontsize #4 {"F"} \fontsize #-1 \raise #1 "#m7"}}% --- Markup nota^
           
           c c^\markup { \translate #'(5 . 0) { 
     
      \override #'(size . 3) { 
        \override #'(fret-diagram-details . (
                                                 
                                                 
                     (orientation . landscape)
                     (number-type . roman-lower)
                     (dot-label-font-mag . 0.9)
                              (fret-label-vertical-offset . -0.5)
                     (finger-code . in-dot)
                     (fret-label-font-mag . 0.6)
                     (fret-label-vertical-offset . 0)
                     (label-dir . -1)
                     (mute-string . "X")
                     (xo-font-magnification . 0.4)
                     (xo-padding . 0.3))) {
    \fret-diagram-verbose #'((place-fret 6 7 4)
                             (place-fret 5 5 3) 
                             (place-fret 4 4 1) (place-fret 4 5 2 blue)
                             (place-fret 3 4 1) (place-fret 3 7 "2 3")
                             (place-fret 2 7 1) (place-fret 2 8 2 blue)
                             (place-fret 1 7 1) 
                                   
                           ; (  barre 5 1 3)
                                   )  } } }   }
 ^\markup \bold \concat {" " \raise #1 {\fontsize #4 {G} \fontsize #-1 \raise #1 "Maj7"}}% ----- Markup nota^
         
         } 
                             \layout { indent = 0 } 
                             }
           
%% ==================================================================================================  Fim Score 1
%%===================================================================================================  Fim Score 1
%% ==================================================================================================  Fim Score 1
           
          \translate #'(0 . -28) {  \score {  
              
                  \new Staff  \with {
    
    \remove "Staff_symbol_engraver" \remove "Clef_engraver"
    \remove "Time_signature_engraver" \remove "Bar_number_engraver"
    \hideNotes
     }          
         \relative c''     { \override Score.SpacingSpanner.spacing-increment = #6
% \override TextScript.fret-diagram-details.orientation = #'landscape  %---- LANDSCAP FRETBOARD                                
           
           c^\markup \with-color #(rgb-color 0 0 0) { \translate #'(5 . 0) { 
     
      \override #'(size . 3) { 
        \override #'(fret-diagram-details . (
                                                 
                                                 
                     (orientation . landscape)
                     (number-type . roman-lower)
                     (dot-label-font-mag . 0.9)
                              (fret-label-vertical-offset . -0.5)
                     (finger-code . in-dot)
                     (fret-label-font-mag . 0.6)
                     (fret-label-vertical-offset . 0)
                     (label-dir . -1)
                     (mute-string . "X")
                     (xo-font-magnification . 0.4)
                     (xo-padding . 0.3))) {
    \fret-diagram-verbose #'((place-fret 6 5 2) 
                             (place-fret 5 4 1 ) (place-fret 5 7 4 blue)
                             (place-fret 4 5 "1 2") (place-fret 4 7 "3 4") 
                             (place-fret 3 6 "2 3")
                             (place-fret 2 5 1) (place-fret 2 8 4) 
                             (place-fret 1 5 1) 
                                   
                           ; (  barre 5 1 3)
                                   )  } } }   } 
           ^\markup \bold \concat {" "  \raise #1 { \fontsize #4 {A} \fontsize #-1 \raise #1 "7"}}% -------- Markup nota^

          c c^\markup { \translate #'(5 . 0) { 
     
      \override #'(size . 3) { 
        \override #'(fret-diagram-details . (
                                                 
                                                 
                     (orientation . landscape)
                     (number-type . roman-lower)
                     (dot-label-font-mag . 0.9)
                              (fret-label-vertical-offset . -0.5)
                     (finger-code . in-dot)
                     (fret-label-font-mag . 0.6)
                     (fret-label-vertical-offset . 0)
                     (label-dir . -1)
                     (mute-string . "X")
                     (xo-font-magnification . 0.4)
                     (xo-padding . 0.3))) {
    \fret-diagram-verbose #'((place-fret 6 5 2 ) (place-fret 6 7 4 blue)
                             (place-fret 5 5 2 ) 
                             (place-fret 4 4 1 ) (place-fret 4 7 4 ) 
                             (place-fret 3 4 1 blue) (place-fret 3 7 4)
                              (place-fret 2 7 4)
                             (place-fret 1 5 1) (place-fret 1 7 4 blue)
                                   
                           ; (barre 5 1 4)
                                   )  } } }   }
   ^\markup \bold \concat {" " \raise #1 {\fontsize #4 {B} \fontsize #-1 \raise #1 "m7"} }% ----------------------- Markup nota^
           c c^\markup { \translate #'(5 . 0) { 
     
      \override #'(size . 3) { 
        \override #'(fret-diagram-details . (
                                                 
                                                 
                     (orientation . landscape)
                     (number-type . roman-lower)
                     (dot-label-font-mag . 0.9)
                              (fret-label-vertical-offset . -0.5)
                     (finger-code . in-dot)
                     (fret-label-font-mag . 0.6)
                     (fret-label-vertical-offset . 0)
                     (label-dir . -1)
                     (mute-string . "X")
                     (xo-font-magnification . 0.4)
                     (xo-padding . 0.3))) {
    \fret-diagram-verbose #'((place-fret 6 5 2 ) (place-fret 6 7 4 blue)
                             (place-fret 5 6 3 ) 
                             (place-fret 4 4 1 ) (place-fret 4 7 4 ) 
                             (place-fret 3 4 1 blue) 
                             (place-fret 2 4 4) (place-fret 2 7 4)
                             (place-fret 1 5 1) (place-fret 1 7 4 blue)
                                   
                           ; (  barre 5 1 3)
                                   )  } } }   }
  ^\markup \bold \concat {" " \raise #1 {\fontsize #4 {B} \fontsize #-1 \raise #1 "7"}}% ----------------------- Markup nota^
           c 
           
           c^\markup { \translate #'(5 . 0) { 
     
      \override #'(size . 3) { 
        \override #'(fret-diagram-details . (
                                                 
                                                 
                     (orientation . landscape)
                     (number-type . roman-lower)
                     (dot-label-font-mag . 0.9)
                              (fret-label-vertical-offset . -0.5)
                     (finger-code . in-dot)
                     (fret-label-font-mag . 0.6)
                     (fret-label-vertical-offset . 0)
                     (label-dir . -1)
                     (mute-string . "X")
                     (xo-font-magnification . 0.4)
                     (xo-padding . 0.3))) {
    \fret-diagram-verbose #'((place-fret 6 7 1)
                             (place-fret 5 4 1 blue) (place-fret 5 7 4)
                             (place-fret 4 5 2 ) 
                             (place-fret 3 4 1 ) (place-fret 3 6 3 blue) 
                             (place-fret 2 5 1) (place-fret 2 8 4)
                             (place-fret 1 7 4)
                                   
                           ; (  barre 5 1 3)
                                   )  } } }   }
           ^\markup \bold \concat {\fontsize #4 {C} \fontsize #-1 \raise #1 "#m7(b5)"}% ----------------------- Markup nota^
           
                      c c^\markup { \translate #'(5 . 0) { 
     
      \override #'(size . 3) { 
        \override #'(fret-diagram-details . (
                                                 
                                                 
                     (orientation . landscape)
                     (number-type . roman-lower)
                     (dot-label-font-mag . 0.9)
                              (fret-label-vertical-offset . -0.5)
                     (finger-code . in-dot)
                     (fret-label-font-mag . 0.6)
                     (fret-label-vertical-offset . 0)
                     (label-dir . -1)
                     (mute-string . "X")
                     (xo-font-magnification . 0.4)
                     (xo-padding . 0.3))) {
    \fret-diagram-verbose #'((place-fret 6 6 2) 
                             (place-fret 5 4 1 gray) (place-fret 5 5 1 red) (place-fret 5 7 3)
                             (place-fret 4 4 1 blue) (place-fret 4 8 4)
                             (place-fret 3 6 2 gray) (place-fret 3 7 3 red) 
                             (place-fret 2 5 1) (place-fret 2 7 3 blue)
                             (place-fret 1 6 2)
                                  
                           ; (  barre 5 1 3)
                                   )  } } }   } 
  ^\markup  \bold \concat { " " \raise #1.5 { \fontsize #4 {"F"} \fontsize #-1 \raise #1 "#7(b13)"}}% ------- Markup nota^
           
          } %-----------------------------------------------------------Relative                      
         \layout { indent = 0} }  
            } 
 
     }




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
 
 \with-color #(rgb-color 0.7 0.7 0.7) {                                     %início da cor cinza para fretboard
    \translate #'(76.8 . 9.8) \mark    \translate #'(66.8 . 9.8) \mark
    \translate #'(56.8 . 9.8) \mark    \translate #'(46.8 . 9.8) \mark
    \translate #'(31.8 . 5.8) \mark \translate #'(31.8 . 13.8) \mark
    \translate #'(16.8 . 9.8) \mark    \translate #'(6.8 . 9.8) \mark

    %===== CORDAS =====
    \path #0.2 #'((moveto 0 0)  (lineto 90 0))   % corda 1 (y = 0)
    \path #0.2 #'((moveto 0 4)  (lineto 90 4))   % corda 2
    \path #0.2 #'((moveto 0 8)  (lineto 90 8))   % corda 3
    \path #0.2 #'((moveto 0 12) (lineto 90 12))  % corda 4
    \path #0.2 #'((moveto 0 16) (lineto 90 16))  % corda 5
    \path #0.2 #'((moveto 0 20) (lineto 90 20)) % corda 6 (opcional visual)

    %===== NUT =====
    \path #0.8 #'((moveto 90.3 0.3) (lineto 90.3 19.7))

    %===== TRASTES =====
    \path #0.2 #'((moveto 85 0) (lineto 85 20))    \path #0.2 #'((moveto 80 0) (lineto 80 20)) % 1 e 2
    \path #0.2 #'((moveto 75 0) (lineto 75 20))    \path #0.2 #'((moveto 70 0) (lineto 70 20)) % 3 e 4
    \path #0.2 #'((moveto 65 0) (lineto 65 20))    \path #0.2 #'((moveto 60 0) (lineto 60 20)) % 5 e 6
    \path #0.2 #'((moveto 55 0) (lineto 55 20))    \path #0.2 #'((moveto 50 0) (lineto 50 20)) % 7 e 8
    \path #0.2 #'((moveto 45 0) (lineto 45 20))    \path #0.2 #'((moveto 40 0) (lineto 40 20)) % 9 e 10
    \path #0.2 #'((moveto 35 0) (lineto 35 20))    \path #0.2 #'((moveto 30 0) (lineto 30 20)) % 11 e 12
    \path #0.2 #'((moveto 25 0) (lineto 25 20))    \path #0.2 #'((moveto 20 0) (lineto 20 20)) % 13 e 14
    \path #0.2 #'((moveto 15 0) (lineto 15 20))    \path #0.2 #'((moveto 10 0) (lineto 10 20)) % 15 e 16
    \path #0.2 #'((moveto 5 0)  (lineto 5 20))     \path #0.2 #'((moveto 0 0)  (lineto 0 20))  % 17 e 18
    
 }                                                                    %fim da cor cinza para fretboard
     
    %=== casas numeredas ===
 \with-color #(rgb-color 0.5 0.5 0.5) { 
   \translate #'(75.5 . 23) \bold "[3ª]"   \translate #'(65.5 . 23) \bold "[5ª]"
 \translate #'(55.5 . 23) \bold "[7ª]"    \translate #'(30 . 23) \bold "[12ª]" }
          % ==========================================================
          % ====================  POSIÇÃO O  =========================
%=====================================================================================     POSIÇÃO O    =====    
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| Mi 1 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
 %  \translate #'(86 . -1) \notafa \translate #'(81 . -1) \notafas \translate #'(76 . -1) \notasol 
     \translate #'(71 . -1) \notasols \translate #'(66 . -1)\notala \translate #'(61 . -1)\notalas
     \translate#'(56 . -1)\notasi \translate #'(51 . -1)\notado
%    \translate #'(46 . -1)\notados
 %   \translate #'(41 . -1) \notare \translate #'(36 . -1) \notares \translate #'(31 . -1) \notami
  %  \translate#'(26 . -1) \notafa \translate #'(21 . -1) \notafas \translate #'(16 . -1) \notasol
   % \translate #'(11 . -1) \notasols \translate #'(6  . -1) \notala \translate #'(1  . -1) \notalas
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| si 2 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    \translate #'(86 . 2.8) \notado \translate #'(81 . 2.8) \notados \translate #'(76 . 2.8) \notare
    \translate #'(71 . 2.8) \notares   \translate #'(66 . 2.8) \notami \translate #'(61 . 2.8) \notafa
    \translate #'(56 . 2.8) \notafas \translate #'(51 . 2.8) \notasol
%    \translate #'(46 . 2.8) \notasols
 %   \translate #'(41 . 2.8) \notala \translate #'(36 . 2.8) \notalas \translate #'(31 . 2.8) \notasi
  %  \translate #'(26 . 2.8) \notado \translate #'(21 . 2.8) \notados \translate #'(16 . 2.8) \notare
   % \translate #'(11 . 2.8) \notares \translate #'(6  . 2.8) \notami \translate #'(1  . 2.8) \notafa
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| sol 3 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
 %   \translate #'(86 . 6.8) \notasols \translate #'(81 . 6.8) \notala \translate #'(76 . 6.8) \notalas
    \translate #'(71 . 6.8) \notasi  \translate #'(66 . 6.8) \notado \translate #'(61 . 6.8) \notados
    \translate #'(56 . 6.8) \notare \translate #'(51 . 6.8) \notares
%    \translate #'(46 . 6.8) \notami
 %   \translate #'(41 . 6.8) \notafa \translate #'(36 . 6.8) \notafas \translate #'(31 . 6.8) \notasol
  %  \translate #'(26 . 6.8) \notasols \translate #'(21 . 6.8) \notala \translate #'(16 . 6.8) \notalas
   % \translate #'(11 . 6.8) \notasi \translate #'(6  . 6.8) \notado \translate #'(1  . 6.8) \notados
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| ré 4 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
  %  \translate #'(86 . 10.8) \notares \translate #'(81 . 10.8) \notami \translate #'(76 . 10.8) \notafa
    \translate #'(71 . 10.8) \notafas \translate #'(66 . 10.8) \notasol \translate #'(61 . 10.8) \notasols
    \translate #'(56 . 10.8) \notala \translate #'(51 . 10.8) \notalas 
%    \translate #'(46 . 10.8) \notasi
 %   \translate #'(41 . 10.8) \notado \translate #'(36 . 10.8) \notados \translate #'(31 . 10.8) \notare
  %  \translate #'(26 . 10.8) \notares \translate #'(21 . 10.8) \notami \translate #'(16 . 10.8) \notafa
   % \translate #'(11 . 10.8) \notafas \translate #'(6  . 10.8) \notasol \translate #'(1  . 10.8) \notasols
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| la 5 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
  %  \translate #'(86 . 14.8) \notalas  \translate #'(81 . 14.8)\notasi  \translate #'(76 . 14.8) \notado
    \translate #'(71 . 14.8) \notados  \translate #'(66 . 14.8) \notare  \translate #'(61 . 14.8) \notares
    \translate #'(56 . 14.8) \notami  \translate #'(51 . 14.8) \notafa 
%    \translate #'(46 . 14.8) \notafas
 %   \translate #'(41 . 14.8) \notasol  \translate #'(36 . 14.8) \notasols  \translate #'(31 . 14.8) \notala
  %  \translate #'(26 . 14.8) \notalas  \translate #'(21 . 14.8) \notasi  \translate #'(16 . 14.8) \notado
   % \translate #'(11 . 14.8) \notados  \translate #'(6  . 14.8) \notare  \translate #'(1  . 14.8) \notares
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| mi 6 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
  %  \translate #'(86 . 18.8) \notafa  \translate #'(81 . 18.8) \notafas  \translate #'(76 . 18.8) \notasol
    \translate #'(71 . 18.8) \notasols  \translate #'(66 . 18.8) \notala  \translate #'(61 . 18.8) \notalas
    \translate #'(56 . 18.8) \notasi  \translate #'(51 . 18.8) \notado  
 %   \translate #'(46 . 18.8) \notados
  %  \translate #'(41 . 18.8) \notare  \translate #'(36 . 18.8) \notares  \translate #'(31 . 18.8) \notami
   % \translate #'(26 . 18.8) \notafa  \translate #'(21 . 18.8) \notafas  \translate #'(16 . 18.8) \notasol
   % \translate #'(11 . 18.8) \notasols  \translate #'(6  . 18.8) \notala  \translate #'(1  . 18.8) \notalas

%  \arwa
 % \translate #'(0 . 27) \with-color #(rgb-color 1 0 0 )  \bold {"mamamia"}
          
          
          
          } % ---------------------------------------> Setas e sobre textos aqui
          }


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%        FIM       %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%======   FIM   =====
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
