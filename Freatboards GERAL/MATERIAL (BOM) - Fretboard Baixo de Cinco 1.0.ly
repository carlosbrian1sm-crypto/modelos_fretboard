\version "2.24.4"

\paper { top-margin = 12\mm bottom-margin = 7\mm left-margin = 18\mm right-margin = 18\mm
  oddHeaderMarkup = \markup \with-dimensions #'(0 . 0) #'(0 . 0) 
      { \translate #'(-5 . -160) \center-column { \epsfile #X #110 #"logo_marca.eps" } }
  oddFooterMarkup = \markup  { \translate #'(23 . 0) \epsfile #X #50.0 #"LogoPe.eps" }
evenFooterMarkup = \oddFooterMarkup evenHeaderMarkup = \oddHeaderMarkup
foot-separation = 0\mm  head-separation = 0\mm }
   
 % ==========================================================
 % ====================   TITULO  =========================
 % ==========================================================
  \markup {
   %{se colocar "\column" aqui dentro, as palavras ficarão empilhadas%} 
    { 
      \fill-line \bold \fontsize #6 {"Bracinho - Baixo de cinco (fretboard)"}
      \vspace #2 %esse espace está para atrás do título.
    }
  }
 % ==========================================================
 % ====================   TEXTO UM  =========================
 % ==========================================================
 
  \markup {  %aqui funciona colocar o \vspace também.
    \column  { \vspace #1 
      \justify
        { \hspace #5 \with-color #(rgb-color 0 0 0) {O bracino (fretboard) abaixo desenhado, é ideal para entendermos
           o que se passa no braço do instrumento, da mesma forma que fazemos em aula quando estamos
           olhando a mão do professor. Lemos assim esse mapinha da direita para a esquerda.

        } }
      \vspace #1  % <-- funciona porque está dentro do column
    }
 %aqui finaliza \markup
  }
%
%
%
%

     %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
     % ==========================================================
     % ====================  ALTERADOR  =========================
     % ==========================================================
     %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
 
    notado = \markup  \halign #-0.7 \raise #0.3 \bold \fontsize #3 { "Dó" } %   DÓ
    notados = \markup \halign #-0.8 \raise #0.3 \fontsize #1.5 { "" }
    notare = \markup \halign #-0.8 \raise #0.3 \fontsize #1.5 { "Ré" }   %   RÉ
    notares = \markup \halign #-0.8 \raise #0.3 \fontsize #1.5 { "" }
    notami = \markup \halign #-0.8 \raise #0.3 \fontsize #1.5 { "Mi" }  %   MI
    notafa = \markup \halign #-0.8 \raise #0.3 \fontsize #1.5 { "Fa" }   %   FA
    notafas = \markup \halign #-0.8 \raise #0.3 \fontsize #1.5  { "" }
    notasol = \markup \halign #-0.8 \raise #0.3 \fontsize #1.5 { "Sol" }  %   SOL
    notasols = \markup \halign #-0.8 \raise #0.3 \fontsize #1.5 { "" }
    notala = \markup \halign #-0.8 \raise #0.3 \fontsize #1.5 { "La" }   %   LA
    notalas = \markup \halign #-0.8 \raise #0.3 \fontsize #1.5 { "" }
    notasi = \markup \halign #-1 \raise #0.3 \fontsize #1.5 { "Si" }   %   SI

    
mark = \markup \fontsize #6 { "." }   %   SI
  %                                                    "𒊹" "Ｏ" "Ｏ" "⦿"  "◌"       
  % ============================================================================ 
\markup { \overlay {  
  % ============================================================================ 
                        %%%%%%%%%%%%%%%%%%%%%%%%
                        %===== NOME CORDAS =====
 \with-color #(rgb-color 0.5 0.5 0.5) {       
   
 \translate #'(-5 . 2.8) \notasi %{MI%}
 \translate #'(-5 . 6.8) \notami %{MI%} 
 \translate #'(-5 . 10.8) \notala %{LA%}
 \translate #'(-5 . 14.8) \notare %{RÉ%} 
 \translate #'(-5 . 18.8) \notasol %{SOL%} 
 }
 
 % ==========================================================
 % ====================  FRETBOARD  =========================
 % ==========================================================
    %=== Marcações ===
 \with-color #'(0.6 0.6 0.6) {
  
\translate #'(11.8 . 5.5) \mark    \translate #'(21.8 . 5.5) \mark
\translate #'(31.8 . 5.5) \mark    \translate #'(41.8 . 5.5) \mark
\translate #'(56.8 . 5.5) \halign #-0.6 \fontsize #2 \bold ". ."
\translate #'(71.8 . 5.5) \mark    \translate #'(81.8 . 2.8) \mark

    %===== CORDAS =====
    \path #0.6 #'((moveto 0 4) (lineto 90 4))
    \path #0.5 #'((moveto 0 8)  (lineto 90 8))   % corda 3
    \path #0.4 #'((moveto 0 12) (lineto 90 12))  % corda 4
    \path #0.3 #'((moveto 0 16) (lineto 90 16))  % corda 5
    \path #0.2 #'((moveto 0 20) (lineto 90 20)) % corda 6

    %===== NUT =====
    \path #0.8 #'((moveto -0.3 4.3) (lineto -0.3 19.7))

    %===== TRASTES =====
    \path #0.3 #'((moveto 85 4) (lineto 85 20))    \path #0.3 #'((moveto 80 4) (lineto 80 20)) % 1 e 2
    \path #0.3 #'((moveto 75 4) (lineto 75 20))    \path #0.3 #'((moveto 70 4) (lineto 70 20)) % 3 e 4
    \path #0.3 #'((moveto 65 4) (lineto 65 20))    \path #0.3 #'((moveto 60 4) (lineto 60 20)) % 5 e 6
    \path #0.3 #'((moveto 55 4) (lineto 55 20))    \path #0.3 #'((moveto 50 4) (lineto 50 20)) % 7 e 8
    \path #0.3 #'((moveto 45 4) (lineto 45 20))    \path #0.3 #'((moveto 40 4) (lineto 40 20)) % 9 e 10
    \path #0.3 #'((moveto 35 4) (lineto 35 20))    \path #0.3 #'((moveto 30 4) (lineto 30 20)) % 11 e 12
    \path #0.3 #'((moveto 25 4) (lineto 25 20))    \path #0.3 #'((moveto 20 4) (lineto 20 20)) % 13 e 14
    \path #0.3 #'((moveto 15 4) (lineto 15 20))    \path #0.3 #'((moveto 10 4) (lineto 10 20)) % 15 e 16
    \path #0.3 #'((moveto 5 4)  (lineto 5 20))     \path #0.3 #'((moveto 90 4)  (lineto 90 20))  % 17 e 18
    
 }  
    %=== casas numeredas ===
\with-color #(rgb-color 0.5 0.5 0.5) { \translate #'(11.5 . -1) \bold "[3ª]" 
\translate #'(21.5 . -1) \bold "[5ª]" \translate #'(31.5 . -1) \bold "[7ª]" \translate #'(56 . -1) \bold "[12ª]" 
}
 
           % ==========================================================
          % ====================  POSIÇÃO O  =========================
          % ==========================================================
    
     %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| sol 3 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    \translate #'(1 . 18.8) \notasols \translate #'(6 . 18.8) \notala \translate #'(11 . 18.8) \notalas
    \translate #'(16 . 18.8) \notasi  \translate #'(21 . 18.8) \notado \translate #'(26 . 18.8) \notados
    \translate #'(31 . 18.8) \notare \translate #'(36 . 18.8) \notares \translate #'(41 . 18.8) \notami
    \translate #'(46 . 18.8) \notafa \translate #'(51 . 18.8) \notafas \translate #'(56 . 18.8) \notasol
    \translate #'(61 . 18.8) \notasols \translate #'(66 . 18.8) \notala \translate #'(71 . 18.8) \notalas
    \translate #'(76 . 18.8) \notasi \translate #'(81 . 18.8) \notado \translate #'(86 . 18.8) \notados

   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| ré 4 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    \translate #'(1 . 14.8) \notares 
    \translate #'(6 . 14.8) \notami 
    \translate #'(11 . 14.8) \notafa
    \translate #'(16 . 14.8) \notafas 
    \translate #'(21 . 14.8) \notasol 
    \translate #'(26 . 14.8) \notasols
    \translate #'(31 . 14.8) \notala 
    \translate #'(36 . 14.8) \notalas 
    \translate #'(41 . 14.8) \notasi
    \translate #'(46 . 14.8) \notado 
    \translate #'(51 . 14.8) \notados 
    \translate #'(56 . 14.8) \notare
    \translate #'(61 . 14.8) \notares 
    \translate #'(66 . 14.8) \notami 
    \translate #'(71 . 14.8) \notafa
    \translate #'(76 . 14.8) \notafas 
    \translate #'(81 . 14.8) \notasol 
    \translate #'(86 . 14.8) \notasols

   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| la 5 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    \translate #'(1 . 10.8) \notalas  
    \translate #'(6 . 10.8) \notasi  
    \translate #'(11 . 10.8) \notado
    \translate #'(16 . 10.8) \notados  
    \translate #'(21 . 10.8) \notare  
    \translate #'(26 . 10.8) \notares
    \translate #'(31 . 10.8) \notami  
    \translate #'(36 . 10.8) \notafa  
    \translate #'(41 . 10.8) \notafas
    \translate #'(46 . 10.8) \notasol  
    \translate #'(51 . 10.8) \notasols  
    \translate #'(56 . 10.8) \notala
    \translate #'(61 . 10.8) \notalas  
    \translate #'(66 . 10.8) \notasi  
    \translate #'(71 . 10.8) \notado
    \translate #'(76 . 10.8) \notados  
    \translate #'(81 . 10.8) \notare  
    \translate #'(86 . 10.8) \notares

   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| mi 6 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    \translate #'(1 . 6.8) \notafa  
    \translate #'(6 . 6.8) \notafas  
    \translate #'(11 . 6.8) \notasol
    \translate #'(16 . 6.8) \notasols  
    \translate #'(21 . 6.8) \notala  
    \translate #'(26 . 6.8) \notalas
    \translate #'(31 . 6.8) \notasi  
    \translate #'(36 . 6.8) \notado  
    \translate #'(41 . 6.8) \notados
    \translate #'(46 . 6.8) \notare  
    \translate #'(51 . 6.8) \notares  
    \translate #'(56 . 6.8) \notami
    \translate #'(61 . 6.8) \notafa  
    \translate #'(66 . 6.8) \notafas  
    \translate #'(71 . 6.8) \notasol
    \translate #'(76 . 6.8) \notasols  
    \translate #'(81 . 6.8) \notala  
    \translate #'(86 . 6.8) \notalas

   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| si 7 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    \translate #'(1 . 2.8) \notado 
    \translate #'(6 . 2.8) \notados 
    \translate #'(11 . 2.8) \notare
    \translate #'(16 . 2.8) \notares 
    \translate #'(21 . 2.8) \notami 
    \translate #'(26 . 2.8) \notafa
    \translate #'(31 . 2.8) \notafas 
    \translate #'(36 . 2.8) \notasol 
    \translate #'(41 . 2.8) \notasols
    \translate #'(46 . 2.8) \notala 
    \translate #'(51 . 2.8) \notalas 
    \translate #'(56 . 2.8) \notasi
    \translate #'(61 . 2.8) \notado 
    \translate #'(66 . 2.8) \notados 
    \translate #'(71 . 2.8) \notare
    \translate #'(76 . 2.8) \notares 
    \translate #'(81 . 2.8) \notami 
    \translate #'(86 . 2.8) \notafa
  
}  }

 % ==========================================================
 % ====================  FIM FRET.  =========================
 % ==========================================================
