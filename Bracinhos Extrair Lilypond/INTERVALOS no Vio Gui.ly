\version "2.24.4"

#(set-default-paper-size '(cons (* 62.7 cm) (* 27.7 cm)))
#(set-global-staff-size 100)
\paper { top-margin = -8.8\mm bottom-margin = 0\mm left-margin = 10.7\mm right-margin = 0\mm
  oddHeaderMarkup = \markup \with-dimensions #'(0 . 0) #'(0 . 0) 
      { \translate #'(-5 . -157) \center-column { "" } }
  oddFooterMarkup = \markup  {"" }
evenFooterMarkup = \oddFooterMarkup evenHeaderMarkup = \oddHeaderMarkup
foot-separation = 0\mm  head-separation = 0\mm }
% =============================================================================

x = \markup { \override #'(font-name . "arial")
                  \fontsize #7 \scale #'(1 . 0.8) { "x" } }  %   SI

% =============================================================================
\markup { \overlay { 
     
\with-color #(rgb-color 0.7 0.7 0.7) \filled-box #'(-1.2 . 70.2) #'(-5.5 . 26) #5 %GREEN
\translate #'(1 . -1)
{ \with-color #(rgb-color 0.99 0.99 0.99) \filled-box #'(0 . 67) #'(-2.4 . 25) #4 }

     
      % ==========================================================
 % ====================  FRETBOARD  =========================
 %===================================================================================== FRETBOARD =====
    %=== Marcações ===
%    \path #0.3 #'((moveto 0 0) (lineto 90 0) (lineto 90 20) (lineto 0 20) (closepath))
 
 
%início da cor cinza para fretboard

\translate #'(-25 . 0) \with-color #(rgb-color 0.7 0.7 0.7) { 

    %===== CORDAS =====
  \path #0.2 #'((moveto 40 0)  (lineto 90 0))   % corda 1 (y = 0)
    \path #0.2 #'((moveto 40 4)  (lineto 90 4))   % corda 2
    \path #0.2 #'((moveto 40 8)  (lineto 90 8))   % corda 3
    \path #0.2 #'((moveto 40 12) (lineto 90 12))  % corda 4
    \path #0.2 #'((moveto 40 16) (lineto 90 16))  % corda 5
  \path #0.2 #'((moveto 40 20) (lineto 90 20)) % corda 6 (opcional visual)



    %===== TRASTES =====
    \path #0.2 #'((moveto 85 0) (lineto 85 20))    \path #0.2 #'((moveto 80 0) (lineto 80 20)) % 1 e 2
    \path #0.2 #'((moveto 75 0) (lineto 75 20))    \path #0.2 #'((moveto 70 0) (lineto 70 20)) % 3 e 4
    \path #0.2 #'((moveto 65 0) (lineto 65 20))    \path #0.2 #'((moveto 60 0) (lineto 60 20)) % 5 e 6
    \path #0.2 #'((moveto 55 0) (lineto 55 20))    \path #0.2 #'((moveto 50 0) (lineto 50 20)) % 7 e 8
    \path #0.2 #'((moveto 45 0) (lineto 45 20))     % 9 e 10

      }  % ----------------- Translate - with-color
      
% ===================================================================================== ACORDE ==
     \translate #'(2.5 . 0) {      \path #2 #'((moveto 40 0) (lineto 40 20)) % pestana
                                   
       \translate #'(40 . 20) \with-color #blue \draw-circle #2 #0 ##t
       \translate #'(30 . 16) \draw-circle #2 #0 ##t
       \translate #'(30 . 12) \draw-circle #2 #0 ##t
            \translate #'(30 . 8) \draw-circle #2 #0 ##t
            \translate #'(40 . 4) \draw-circle #2 #0 ##t
            \translate #'(50 . 0) \draw-circle #2 #0 ##t
     %  \translate #'(20 . 9.8) \draw-circle #2 #0 ##t
     %  \translate #'(20 . 20) \draw-circle #2 #0 ##t
     }   
     
% ============================================================================== Nome Intervalos ==
 \translate #'(13 . 19) \left-align \bold \with-color #black \x
 \translate #'(3 . 16) \left-align \bold \with-color #blue "Fundamental"
 \translate #'(3 . 12) \left-align \bold \with-color #black "Quinta Justa"
 \translate #'(3 . 8) \left-align \bold \with-color #black "Fundamental"
 \translate #'(3 . 4) \left-align \bold \with-color #black "Terça Maior"
 \translate #'(3 . 0) \left-align \bold \with-color #black "Quinta Justa"


% ------------------------------------------------------------------------------

}   }

