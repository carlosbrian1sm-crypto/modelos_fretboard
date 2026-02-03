\version "2.24.4"
#(set-default-paper-size '(cons (* 35.1 cm) (* 60 cm)))
#(set-global-staff-size 100)
\paper { top-margin = -8.5\mm bottom-margin = 0\mm left-margin = 0\mm right-margin = 0\mm
  oddHeaderMarkup = \markup \with-dimensions #'(0 . 0) #'(0 . 0) 
      { \translate #'(-5 . -157) \center-column { "" } }
  oddFooterMarkup = \markup  {"" }
evenFooterMarkup = \oddFooterMarkup evenHeaderMarkup = \oddHeaderMarkup
foot-separation = 0\mm  head-separation = -1\mm
#(define fonts (make-pango-font-tree
      "Bookman Old Style"   ; roman (textos normais)
      "Book Antiqua"        ; sans (títulos e cabeçalhos)
      "Courier New"         ;( typewriter (monoespaçda) 
      (/ staff-height 7)))  % tamanho 7 

}

casa =  \markup { \overlay {
      \path #0.2 #'((moveto 0 0)  (lineto 0 4)) \path #0.2 #'((moveto 4 4)  (lineto 4 0))
      \path #0.2 #'((moveto 0 4)  (lineto 4 4))
      \path #0.2 #'((moveto 0 0)  (lineto 1 0)) \path #0.2 #'((moveto 3 0)  (lineto 4 0))
       \path #0.2 #'((moveto 1 0)  (lineto 2 -2)) \path #0.2 #'((moveto 3 0)  (lineto 2 -2))
      
      \translate #'(1.8 . 1)
                                      { \bold \fontsize #2 \halign #'0 "1ª"}
} }

% --------------------------------------------------------------------------------------------
% ---------------------------------  FUNDO  -------------------------------------------

\markup \with-color #(rgb-color 0 0 0) { \translate #'(0 . 0) \overlay {
     
          \with-color #(rgb-color 0.7 0.7 0.7) \filled-box #'(0 . 40) #'(-4.5 . 63.8) #5
          \with-color #(rgb-color 0.99 0.99 0.99) \filled-box #'(2 . 38) #'(-2.5 . 61.8) #5


               
% ================================== FRETBORD =========================================
       
        \translate #'(9.7 . -1) \scale #'(0.95 . 0.95)  { % ------------------ Translate FretBoard


%                  ============ POSIÇÃO CASA ===============
              
   %    \translate #'(-6 . 50.8) \rotate #'90 { \scale #'(0.8 . 0.8) \casa } 

%                ================== ACORDE =================

         \translate #'(12.5 . 60.5) { \center-align \concat {\fontsize #'7  \bold 
                                             "C"
     %     {\bold \raise #'1.5 \fontsize #'2 "Maj7"} 
                                                           } }  %   <----- Cifra do Acorde
         
         \translate #'(12.5 . 57) { \fontsize #'2 \center-align "Dó Maior" }   %   <----- Nome do Acorde
             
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

    \path #0.2 #'((moveto 0     20) (lineto 0 56))       % Mi 6  
    \path #0.2 #'((moveto 5.1   5) (lineto 5.1 56))     % La 5
    \path #0.2 #'((moveto 10.2  7) (lineto 10.2 56))    % Ré 4
    
    \path #0.2 #'((moveto 15.3  9) (lineto 15.2 56))   % Sol 3
    \path #0.2 #'((moveto 20.4  11) (lineto 20.4 56))    % Si 2
    \path #0.2 #'((moveto 25.5  13) (lineto 25.5 56))   % Mi 1
    
       
} %------------------------------------------ Cor cinza das linhas

% -------------- CORDAS A TOCAR -------------------------------- ● ○ 

\translate #'(0 . 17.5) {
     \with-color #(rgb-color 0 0 0) \fontsize #'7
     \override #'(font-name . "arial")  { 
\translate #'(0 . 0) \center-align "x" \translate #'(5.1 . 0) \center-align "○"
\translate #'(10.2 . 0) \center-align "●" \translate #'(15.3 . 0) \center-align "●" 
\translate #'(20.4 . 0) \center-align "●" \translate #'(25.5 . 0) \center-align "●"

% marcação do fretbord
\with-color #(rgb-color 0.5 0.5 0.5) \fontsize #'-8
{\translate #'(12.65 . 19) \center-align "●" \translate #'(12.65 . 5.2) \center-align "●"}
     }

}

% -------------- CORDAS A TOCAR ----------------------- FIM de Cordas a tocar

% ==============================   Dedos  ================================== - - - - - DEDOS
%---------------------------------------------------------------------------

\translate #'(-1.2 . 22) {  % - CASA de 7 em 7 - CORDA de 5 em 5 (25 . 28) Mi Prima

%    P E S T A N A 
 %    \translate #'(0 . 28) \path #0.55 #'((moveto 3.5 1.5)  (lineto 28 1.5))

%    N Ú M E R O   D O S   D E D O S

      \translate #'(20 . 28) \rotate #'90 {  \override #'(thickness . 4)
                                    \circle  { \fontsize #'6 \bold "1"}}
      \translate #'(10 . 21) \rotate #'90 {  \override #'(thickness . 4)
                                    \circle  { \fontsize #'6 \bold "2"}}
      \translate #'(5 . 14) \rotate #'90 {  \override #'(thickness . 4)
                                    \circle  { \fontsize #'6 \bold "3"}}
   %   \translate #'(10 . 14) \rotate #'90 {  \override #'(thickness . 4)
    %                                \circle  { \fontsize #'6 \bold "4"}}
      
     } %------------------------------------------- Translate Dedos
     
%------------------------------------------------------------------------------ Fim Dedos

      
        } %------------------------------------------ Translate FretBoard
        
        
% ----------------------------- S C O R E ------------------------------------- início Score
     
     \translate #'(-0.5 . 8.5) { \score  {  
              
                  \new Staff  \with {  \magnifyStaff #1.61
    
  %  \remove "Staff_symbol_engraver" \remove "Clef_engraver" 
  \remove "Time_signature_engraver"
    \omit Stem \omit Beam \omit Flag 
  %  \remove "Stem_engraver" \remove "Beam_engraver"
   % \hideNotes
     }          
         \relative c'     {  \override Score.SpacingSpanner.spacing-increment = #3
 \override TextScript.fret-diagram-details.orientation = #'landscape  %---- LANDSCAP FRETBOARD                                
           
       
% \once \override NoteColumn.force-hshift = #-1.2

 % \once \override NoteColumn.force-hshift = #-2.4
 % \tuplet 6/4
                      <<
  { \once \override NoteColumn.force-hshift = #-1.5 	\hideNotes	g' }
  \\ { \once \override NoteColumn.force-hshift = #0.8 	c, }
  \\ { \once \override NoteColumn.force-hshift = #3.1 	e }
  \\ { \once \override NoteColumn.force-hshift = #5.4 	g }
    \\ { \once \override NoteColumn.force-hshift = #7.7	c }
        \\ { \once \override NoteColumn.force-hshift = #10 	e }
>>

                        
                        
       }   %------------------------------------------------- Notes	
       
          }   %---------------------------------------------- Score	
          
               }  %------------------------------------------ Translate score

%-------------------------------------------------------------------------------- Fim Score
       
                    } %------------------------------------------ Overlay
                    
                         } %------------------------------------------ Markup All