\version "2.24.4"

\paper { 
  top-margin = 12\mm
  bottom-margin = 20\mm
  left-margin = 20\mm
  right-margin = 20\mm
  oddHeaderMarkup = \markup { \fill-line \fontsize #-2 {"Material Cursos BrianAulas"} }
  oddFooterMarkup = \markup { \hspace #40 \fontsize #0 { BrianAulas © 2025 } }
  
} 
 % ==========================================================
 % ====================   TITULO  =========================
 % ==========================================================
  \markup {
   %{se colocar "\column" aqui dentro, as palavras ficarão empilhadas%} 
    { 
      \fill-line \bold \fontsize #7 {"Bracinho ou Mapinha (fretboard)"}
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
  %                                                    "𒊹" "Ｏ" "Ｏ" "⦿"  "◌"                      %
  % ============================================================================ 
\markup { \overlay {  
  % ============================================================================ 
                        %%%%%%%%%%%%%%%%%%%%%%%%
                        %===== NOME CORDAS =====
 \with-color #(rgb-color 0.5 0.5 0.5) {       
   
 \translate #'(92 . 19) \notami %{MI%} \translate #'(92 . 15) \notala %{LA%} \translate #'(92 . 11) \notare %{RÉ%}
 \translate #'(92 . 7)  \notasol %{SOL%} \translate #'(92 . 3)  \notasi %{SI%} \translate #'(92 . -1) \notami %{MI%}
 }
 
          % ==========================================================
          % ====================  POSIÇÃO O  =========================
          % ==========================================================
    
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| Mi 1 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
   \translate #'(86 . -1) \notafa \translate #'(81 . -1) \notafas \translate #'(76 . -1) \notasol 
   \translate #'(71 . -1) \notasols \translate #'(66 . -1)\notala \translate #'(61 . -1)\notalas
   \translate#'(56 . -1)\notasi \translate #'(51 . -1)\notado \translate #'(46 . -1)\notados
   \translate #'(41 . -1) \notare \translate #'(36 . -1) \notares \translate #'(31 . -1) \notami
   \translate#'(26 . -1) \notafa \translate #'(21 . -1) \notafas \translate #'(16 . -1) \notasol
   \translate #'(11 . -1) \notasols \translate #'(6  . -1) \notala \translate #'(1  . -1) \notalas
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| si 2 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    \translate #'(86 . 2.8) \notado \translate #'(81 . 2.8) \notados \translate #'(76 . 2.8) \notare
    \translate #'(71 . 2.8) \notares \translate #'(66 . 2.8) \notami \translate #'(61 . 2.8) \notafa
    \translate #'(56 . 2.8) \notafas \translate #'(51 . 2.8) \notasol \translate #'(46 . 2.8) \notasols
    \translate #'(41 . 2.8) \notala \translate #'(36 . 2.8) \notalas \translate #'(31 . 2.8) \notasi
    \translate #'(26 . 2.8) \notado \translate #'(21 . 2.8) \notados \translate #'(16 . 2.8) \notare
    \translate #'(11 . 2.8) \notares \translate #'(6  . 2.8) \notami \translate #'(1  . 2.8) \notafa
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| sol 3 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    \translate #'(86 . 6.8) \notasols \translate #'(81 . 6.8) \notala \translate #'(76 . 6.8) \notalas
    \translate #'(71 . 6.8) \notasi \translate #'(66 . 6.8) \notado \translate #'(61 . 6.8) \notados
    \translate #'(56 . 6.8) \notare \translate #'(51 . 6.8) \notares \translate #'(46 . 6.8) \notami
    \translate #'(41 . 6.8) \notafa \translate #'(36 . 6.8) \notafas \translate #'(31 . 6.8) \notasol
    \translate #'(26 . 6.8) \notasols \translate #'(21 . 6.8) \notala \translate #'(16 . 6.8) \notalas
    \translate #'(11 . 6.8) \notasi \translate #'(6  . 6.8) \notado \translate #'(1  . 6.8) \notados
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| ré 4 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    \translate #'(86 . 10.8) \notares \translate #'(81 . 10.8) \notami \translate #'(76 . 10.8) \notafa
    \translate #'(71 . 10.8) \notafas \translate #'(66 . 10.8) \notasol \translate #'(61 . 10.8) \notasols
    \translate #'(56 . 10.8) \notala \translate #'(51 . 10.8) \notalas \translate #'(46 . 10.8) \notasi
    \translate #'(41 . 10.8) \notado \translate #'(36 . 10.8) \notados \translate #'(31 . 10.8) \notare
    \translate #'(26 . 10.8) \notares \translate #'(21 . 10.8) \notami \translate #'(16 . 10.8) \notafa
    \translate #'(11 . 10.8) \notafas \translate #'(6  . 10.8) \notasol \translate #'(1  . 10.8) \notasols
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| la 5 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    \translate #'(86 . 14.8) \notalas  \translate #'(81 . 14.8)\notasi  \translate #'(76 . 14.8) \notado
    \translate #'(71 . 14.8) \notados  \translate #'(66 . 14.8) \notare  \translate #'(61 . 14.8) \notares
    \translate #'(56 . 14.8) \notami  \translate #'(51 . 14.8) \notafa  \translate #'(46 . 14.8) \notafas
    \translate #'(41 . 14.8) \notasol  \translate #'(36 . 14.8) \notasols  \translate #'(31 . 14.8) \notala
    \translate #'(26 . 14.8) \notalas  \translate #'(21 . 14.8) \notasi  \translate #'(16 . 14.8) \notado
    \translate #'(11 . 14.8) \notados  \translate #'(6  . 14.8) \notare  \translate #'(1  . 14.8) \notares
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| mi 6 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    \translate #'(86 . 18.8) \notafa  \translate #'(81 . 18.8) \notafas  \translate #'(76 . 18.8) \notasol
    \translate #'(71 . 18.8) \notasols  \translate #'(66 . 18.8) \notala  \translate #'(61 . 18.8) \notalas
    \translate #'(56 . 18.8) \notasi  \translate #'(51 . 18.8) \notado  \translate #'(46 . 18.8) \notados
    \translate #'(41 . 18.8) \notare  \translate #'(36 . 18.8) \notares  \translate #'(31 . 18.8) \notami
    \translate #'(26 . 18.8) \notafa  \translate #'(21 . 18.8) \notafas  \translate #'(16 . 18.8) \notasol
    \translate #'(11 . 18.8) \notasols  \translate #'(6  . 18.8) \notala  \translate #'(1  . 18.8) \notalas
 % ==========================================================
 % ====================  FRETBOARD  =========================
 % ==========================================================
    %=== Marcações ===
  %  \path #0.3 #'((moveto 0 0) (lineto 90 0) (lineto 90 20) (lineto 0 20) (closepath))
  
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
    
    %=== casas numeredas ===
  \with-color #(rgb-color 0.5 0.5 0.5) { \translate #'(75.5 . 23) \bold "[3ª]"    \translate #'(65.5 . 23) \bold "[5ª]"
    \translate #'(55.5 . 23) \bold "[7ª]"    \translate #'(30 . 23) \bold "[12ª]" }
  
  
}  }

 % ==========================================================
 % ====================  FIM FRET.  =========================
 % ==========================================================
 
 % ==========================================================
 % ====================   TEXTO DOIS  =========================
 % ==========================================================
 
  \markup {  %aqui funciona colocar o \vspace também.
    \column  { \vspace #2 
      \justify
        { \hspace #5 \with-color #(rgb-color 0 0 0) {Já o mapinha (ou bracinho) desenhado dessa forma abaixo,
          é ideal para quando estamos praticando. Assim, acompanhamos as notas enquanto executamos
          em nosso próprio instrumento, fazendo a leitura de baixo para cima e da esquerda para a direita.

        } }
      \vspace #2  % <-- funciona porque está dentro do column
    }
 %aqui finaliza \markup
  }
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

mark = \markup \fontsize #6 { "." }   %  marcação bolinha
  %                                                    "𒊹" "Ｏ" "Ｏ" "⦿"  "◌"                      %
% ============================================================================
\markup { \overlay {  
  % NOME CORDAS (X +5)
  \with-color #(rgb-color 0.5 0.5 0.5) {       
    \translate #'(0.5 . 19) \notami %{MI%} \translate #'(0.5 . 15) \notasi %{SI%} \translate #'(0.5 . 11) \notasol %{SOL%}
    \translate #'(0.5 . 7) \notare %{RÉ%}  \translate #'(0.5 . 3) \notala %{LA%}  \translate #'(0.5 . -1) \notami %{MI%}
  }

  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| Mi 1 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
  \translate #'(6 . 18.8) \notafa \translate #'(11 . 18.8) \notafas \translate #'(16 . 18.8) \notasol 
  \translate #'(21 . 18.8) \notasols \translate #'(26 . 18.8)\notala \translate #'(31 . 18.8)\notalas
  \translate#'(36 . 18.8)\notasi \translate #'(41 . 18.8) \notado \translate #'(46 . 18.8) \notados
  \translate #'(51 . 18.8) \notare \translate #'(56 . 18.8) \notares \translate #'(61 . 18.8) \notami
  \translate#'(66 . 18.8) \notafa \translate #'(71 . 18.8) \notafas \translate #'(76 . 18.8) \notasol
  \translate #'(81 . 18.8) \notasols \translate #'(86 . 18.8) \notala \translate #'(91 . 18.8) \notalas
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| si 2 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
  \translate #'(6 . 14.8) \notado \translate #'(11 . 14.8) \notados \translate #'(16 . 14.8) \notare
  \translate #'(21 . 14.8) \notares \translate #'(26 . 14.8) \notami \translate #'(31 . 14.8) \notafa
  \translate #'(36 . 14.8) \notafas \translate #'(41 . 14.8) \notasol \translate #'(46 . 14.8) \notasols
  \translate #'(51 . 14.8) \notala \translate #'(56 . 14.8) \notalas \translate #'(61 . 14.8) \notasi
  \translate #'(66 . 14.8) \notado \translate #'(71 . 14.8) \notados \translate #'(76 . 14.8) \notare
  \translate #'(81 . 14.8) \notares \translate #'(86 . 14.8) \notami \translate #'(91 . 14.8) \notafa
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| sol 3 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
  \translate #'(6 . 10.8) \notasols \translate #'(11 . 10.8) \notala \translate #'(16 . 10.8) \notalas
  \translate #'(21 . 10.8) \notasi \translate #'(26 . 10.8) \notado \translate #'(31 . 10.8) \notados
  \translate #'(36 . 10.8) \notare \translate #'(41 . 10.8) \notares \translate #'(46 . 10.8) \notami
  \translate #'(51 . 10.8) \notafa \translate #'(56 . 10.8) \notafas \translate #'(61 . 10.8) \notasol
  \translate #'(66 . 10.8) \notasols \translate #'(71 . 10.8) \notala \translate #'(76 . 10.8) \notalas
  \translate #'(81 . 10.8) \notasi \translate #'(86 . 10.8) \notado \translate #'(91 . 10.8) \notados
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| ré 4 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
  \translate #'(6 . 6.8) \notares \translate #'(11 . 6.8) \notami \translate #'(16 . 6.8) \notafa
  \translate #'(21 . 6.8) \notafas \translate #'(26 . 6.8) \notasol \translate #'(31 . 6.8) \notasols
  \translate #'(36 . 6.8) \notala \translate #'(41 . 6.8) \notalas \translate #'(46 . 6.8) \notasi
  \translate #'(51 . 6.8) \notado \translate #'(56 . 6.8) \notados \translate #'(61 . 6.8) \notare
  \translate #'(66 . 6.8) \notares \translate #'(71 . 6.8) \notami \translate #'(76 . 6.8) \notafa
  \translate #'(81 . 6.8) \notafas \translate #'(86 . 6.8) \notasol \translate #'(91 . 6.8) \notasols
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| la 5|%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
  \translate #'(6 . 2.8) \notalas  \translate #'(11 . 2.8)\notasi  \translate #'(16 . 2.8) \notado
  \translate #'(21 . 2.8) \notados  \translate #'(26 . 2.8) \notare  \translate #'(31 . 2.8) \notares
  \translate #'(36 . 2.8) \notami  \translate #'(41 . 2.8) \notafa  \translate #'(46 . 2.8) \notafas
  \translate #'(51 . 2.8) \notasol  \translate #'(56 . 2.8) \notasols  \translate #'(61 . 2.8) \notala
  \translate #'(66 . 2.8) \notalas  \translate #'(71 . 2.8) \notasi  \translate #'(76 . 2.8) \notado
  \translate #'(81 . 2.8) \notados  \translate #'(86 . 2.8) \notare  \translate #'(91 . 2.8) \notares
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| mi 6 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
  \translate #'(6 . -1) \notafa  \translate #'(11 . -1) \notafas  \translate #'(16 . -1) \notasol
  \translate #'(21 . -1) \notasols  \translate #'(26 . -1) \notala  \translate #'(31 . -1) \notalas
  \translate #'(36 . -1) \notasi  \translate #'(41 . -1) \notado  \translate #'(46 . -1) \notados
  \translate #'(51 . -1) \notare  \translate #'(56 . -1) \notares  \translate #'(61 . -1) \notami
  \translate #'(66 . -1) \notafa  \translate #'(71 . -1) \notafas  \translate #'(76 . -1) \notasol
  \translate #'(81 . -1) \notasols  \translate #'(86 . -1) \notala  \translate #'(91 . -1) \notalas
 
 % ==========================================================
 % ====================  FRETBOARD  =========================
 % ==========================================================
    %=== Marcações === 
  %  \path #0.3 #'((moveto 0 0) (lineto 90 0) (lineto 90 20) (lineto 0 20) (closepath))
  
  \translate #'(16.8 . 9.8) \mark    \translate #'(26.8 . 9.8) \mark
  \translate #'(36.8 . 9.8) \mark    \translate #'(46.8 . 9.8) \mark
  \translate #'(61.8 . 5.8) \mark    \translate #'(61.8 . 13.8) \mark
  \translate #'(76.8 . 9.8) \mark    \translate #'(86.8 . 9.8) \mark

   %=== Cordas === 
  \path #0.2 #'((moveto 5 0)  (lineto 95 0))   % corda 1
  \path #0.2 #'((moveto 5 4)  (lineto 95 4))   % corda 2
  \path #0.2 #'((moveto 5 8)  (lineto 95 8))   % corda 3
  \path #0.2 #'((moveto 5 12) (lineto 95 12))  % corda 4
  \path #0.2 #'((moveto 5 16) (lineto 95 16))  % corda 5
  \path #0.2 #'((moveto 5 20) (lineto 95 20)) % corda 6

   %=== nut === 
  \path #0.8 #'((moveto 4.8 0.3) (lineto 4.8 19.7))

   %=== trastes === 
  \path #0.2 #'((moveto 95 0) (lineto 95 20))
  \path #0.2 #'((moveto 90 0) (lineto 90 20))    \path #0.2 #'((moveto 85 0) (lineto 85 20))
  \path #0.2 #'((moveto 80 0) (lineto 80 20))    \path #0.2 #'((moveto 75 0) (lineto 75 20))
  \path #0.2 #'((moveto 70 0) (lineto 70 20))    \path #0.2 #'((moveto 65 0) (lineto 65 20))
  \path #0.2 #'((moveto 60 0) (lineto 60 20))    \path #0.2 #'((moveto 55 0) (lineto 55 20))
  \path #0.2 #'((moveto 50 0) (lineto 50 20))    \path #0.2 #'((moveto 45 0) (lineto 45 20))
  \path #0.2 #'((moveto 40 0) (lineto 40 20))    \path #0.2 #'((moveto 35 0) (lineto 35 20))
  \path #0.2 #'((moveto 30 0) (lineto 30 20))    \path #0.2 #'((moveto 25 0) (lineto 25 20))
  \path #0.2 #'((moveto 20 0) (lineto 20 20))    \path #0.2 #'((moveto 15 0) (lineto 15 20))
  \path #0.2 #'((moveto 10 0) (lineto 10 20))    

  %=== casas numeredas ===
  \with-color #(rgb-color 0.5 0.5 0.5) { \translate #'(15.5 . -4) \bold "[3ª]"    \translate #'(25.5 . -4) \bold "[5ª]"
    \translate #'(35.5 . -4) \bold "[7ª]"    \translate #'(60 . -4) \bold "[12ª]" }

} }

 % ==========================================================
 % ====================  FIM FRET.  =========================
 % ==========================================================
 % ==========================================================
 % ====================   TEXTO TRÊS  =========================
 % ==========================================================
 
  \markup {  %aqui funciona colocar o \vspace também.
    \column  { \vspace #2 
      \justify
        { \hspace #5 \with-color #(rgb-color 0 0 0) {Agora experimente o mapinha com uma
                                       marcação intuitiva para estudos.

        } }
      \vspace #2  % <-- funciona porque está dentro do column
    }
 %aqui finaliza \markup
  }
%
%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% ==========================================================
% ====================  ALTERADOR  =========================
% ==========================================================
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

notado = \markup  \halign #-1 \raise #0.2 \bold \fontsize #3 { "Ｏ" } %   DÓ
notados = \markup \halign #-0.8 \raise #0.3 \fontsize #1.5 { "" }
notare = \markup \halign #-1.1 \raise #0.4 \fontsize #1.5 { "𒊹" }   %   RÉ
notares = \markup \halign #-1.1 \raise #0.3 \fontsize #1.5 { "" }
notami = \markup \halign #-1.1 \raise #0.4 \fontsize #1.5 { "𒊹" }  %   MI
notafa = \markup \halign #-1.1 \raise #0.4 \fontsize #1.5 { "𒊹" }   %   FA
notafas = \markup \halign #-1.1 \raise #0.3 \fontsize #1.5  { "" }
notasol = \markup \halign #-1.1 \raise #0.4 \fontsize #1.5 { "𒊹" }  %   SOL
notasols = \markup \halign #-1.1 \raise #0.3 \fontsize #1.5 { "" }
notala = \markup \halign #-1.1 \raise #0.4 \fontsize #1.5 { "𒊹" }   %   LA
notalas = \markup \halign #-1.1 \raise #0.3 \fontsize #1.5 { "" }
notasi = \markup \halign #-1.1 \raise #0.4 \fontsize #1.5 { "𒊹" }   %   SI

mark = \markup \fontsize #6 { "." }   %  marcação bolinha

  %       "𒊹" => halign -1.1 raise 0.4  || "Ｏ" => halign -1 raise 0.2              "Ｏ" "⦿"  "◌"    %
% ============================================================================
\markup { \overlay {  
  % NOME CORDAS (X +5)
  \with-color #(rgb-color 0.5 0.5 0.5) {       
    \translate #'(0.5 . 19) \notami %{MI%} \translate #'(0.5 . 15) \notasi %{SI%} \translate #'(0.5 . 11) \notasol %{SOL%}
    \translate #'(0.5 . 7) \notare %{RÉ%}  \translate #'(0.5 . 3) \notala %{LA%}  \translate #'(0.5 . -1) \notami %{MI%}
  }

  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| Mi 1 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
  \translate #'(6 . 18.8) \notafa \translate #'(11 . 18.8) \notafas \translate #'(16 . 18.8) \notasol 
  \translate #'(21 . 18.8) \notasols \translate #'(26 . 18.8)\notala \translate #'(31 . 18.8)\notalas
  \translate#'(36 . 18.8)\notasi \translate #'(41 . 18.8) \notado \translate #'(46 . 18.8) \notados
  \translate #'(51 . 18.8) \notare \translate #'(56 . 18.8) \notares \translate #'(61 . 18.8) \notami
  \translate#'(66 . 18.8) \notafa \translate #'(71 . 18.8) \notafas \translate #'(76 . 18.8) \notasol
  \translate #'(81 . 18.8) \notasols \translate #'(86 . 18.8) \notala \translate #'(91 . 18.8) \notalas
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| si 2 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
  \translate #'(6 . 14.8) \notado \translate #'(11 . 14.8) \notados \translate #'(16 . 14.8) \notare
  \translate #'(21 . 14.8) \notares \translate #'(26 . 14.8) \notami \translate #'(31 . 14.8) \notafa
  \translate #'(36 . 14.8) \notafas \translate #'(41 . 14.8) \notasol \translate #'(46 . 14.8) \notasols
  \translate #'(51 . 14.8) \notala \translate #'(56 . 14.8) \notalas \translate #'(61 . 14.8) \notasi
  \translate #'(66 . 14.8) \notado \translate #'(71 . 14.8) \notados \translate #'(76 . 14.8) \notare
  \translate #'(81 . 14.8) \notares \translate #'(86 . 14.8) \notami \translate #'(91 . 14.8) \notafa
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| sol 3 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
  \translate #'(6 . 10.8) \notasols \translate #'(11 . 10.8) \notala \translate #'(16 . 10.8) \notalas
  \translate #'(21 . 10.8) \notasi \translate #'(26 . 10.8) \notado \translate #'(31 . 10.8) \notados
  \translate #'(36 . 10.8) \notare \translate #'(41 . 10.8) \notares \translate #'(46 . 10.8) \notami
  \translate #'(51 . 10.8) \notafa \translate #'(56 . 10.8) \notafas \translate #'(61 . 10.8) \notasol
  \translate #'(66 . 10.8) \notasols \translate #'(71 . 10.8) \notala \translate #'(76 . 10.8) \notalas
  \translate #'(81 . 10.8) \notasi \translate #'(86 . 10.8) \notado \translate #'(91 . 10.8) \notados
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| ré 4 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
  \translate #'(6 . 6.8) \notares \translate #'(11 . 6.8) \notami \translate #'(16 . 6.8) \notafa
  \translate #'(21 . 6.8) \notafas \translate #'(26 . 6.8) \notasol \translate #'(31 . 6.8) \notasols
  \translate #'(36 . 6.8) \notala \translate #'(41 . 6.8) \notalas \translate #'(46 . 6.8) \notasi
  \translate #'(51 . 6.8) \notado \translate #'(56 . 6.8) \notados \translate #'(61 . 6.8) \notare
  \translate #'(66 . 6.8) \notares \translate #'(71 . 6.8) \notami \translate #'(76 . 6.8) \notafa
  \translate #'(81 . 6.8) \notafas \translate #'(86 . 6.8) \notasol \translate #'(91 . 6.8) \notasols
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| la 5|%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
  \translate #'(6 . 2.8) \notalas  \translate #'(11 . 2.8)\notasi  \translate #'(16 . 2.8) \notado
  \translate #'(21 . 2.8) \notados  \translate #'(26 . 2.8) \notare  \translate #'(31 . 2.8) \notares
  \translate #'(36 . 2.8) \notami  \translate #'(41 . 2.8) \notafa  \translate #'(46 . 2.8) \notafas
  \translate #'(51 . 2.8) \notasol  \translate #'(56 . 2.8) \notasols  \translate #'(61 . 2.8) \notala
  \translate #'(66 . 2.8) \notalas  \translate #'(71 . 2.8) \notasi  \translate #'(76 . 2.8) \notado
  \translate #'(81 . 2.8) \notados  \translate #'(86 . 2.8) \notare  \translate #'(91 . 2.8) \notares
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| mi 6 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
  \translate #'(6 . -1) \notafa  \translate #'(11 . -1) \notafas  \translate #'(16 . -1) \notasol
  \translate #'(21 . -1) \notasols  \translate #'(26 . -1) \notala  \translate #'(31 . -1) \notalas
  \translate #'(36 . -1) \notasi  \translate #'(41 . -1) \notado  \translate #'(46 . -1) \notados
  \translate #'(51 . -1) \notare  \translate #'(56 . -1) \notares  \translate #'(61 . -1) \notami
  \translate #'(66 . -1) \notafa  \translate #'(71 . -1) \notafas  \translate #'(76 . -1) \notasol
  \translate #'(81 . -1) \notasols  \translate #'(86 . -1) \notala  \translate #'(91 . -1) \notalas
 
 % ==========================================================
 % ====================  FRETBOARD  =========================
 % ==========================================================
    %=== Marcações === 
  %  \path #0.3 #'((moveto 0 0) (lineto 90 0) (lineto 90 20) (lineto 0 20) (closepath))
  
  \translate #'(16.8 . 9.8) \mark    \translate #'(26.8 . 9.8) \mark
  \translate #'(36.8 . 9.8) \mark    \translate #'(46.8 . 9.8) \mark
  \translate #'(61.8 . 5.8) \mark    \translate #'(61.8 . 13.8) \mark
  \translate #'(76.8 . 9.8) \mark    \translate #'(86.8 . 9.8) \mark

   %=== Cordas === 
  \path #0.2 #'((moveto 5 0)  (lineto 95 0))   % corda 1
  \path #0.2 #'((moveto 5 4)  (lineto 95 4))   % corda 2
  \path #0.2 #'((moveto 5 8)  (lineto 95 8))   % corda 3
  \path #0.2 #'((moveto 5 12) (lineto 95 12))  % corda 4
  \path #0.2 #'((moveto 5 16) (lineto 95 16))  % corda 5
  \path #0.2 #'((moveto 5 20) (lineto 95 20)) % corda 6

   %=== nut === 
  \path #0.8 #'((moveto 4.8 0.3) (lineto 4.8 19.7))

   %=== trastes === 
  \path #0.2 #'((moveto 95 0) (lineto 95 20))
  \path #0.2 #'((moveto 90 0) (lineto 90 20))    \path #0.2 #'((moveto 85 0) (lineto 85 20))
  \path #0.2 #'((moveto 80 0) (lineto 80 20))    \path #0.2 #'((moveto 75 0) (lineto 75 20))
  \path #0.2 #'((moveto 70 0) (lineto 70 20))    \path #0.2 #'((moveto 65 0) (lineto 65 20))
  \path #0.2 #'((moveto 60 0) (lineto 60 20))    \path #0.2 #'((moveto 55 0) (lineto 55 20))
  \path #0.2 #'((moveto 50 0) (lineto 50 20))    \path #0.2 #'((moveto 45 0) (lineto 45 20))
  \path #0.2 #'((moveto 40 0) (lineto 40 20))    \path #0.2 #'((moveto 35 0) (lineto 35 20))
  \path #0.2 #'((moveto 30 0) (lineto 30 20))    \path #0.2 #'((moveto 25 0) (lineto 25 20))
  \path #0.2 #'((moveto 20 0) (lineto 20 20))    \path #0.2 #'((moveto 15 0) (lineto 15 20))
  \path #0.2 #'((moveto 10 0) (lineto 10 20))    

  %=== casas numeredas ===
  \with-color #(rgb-color 0.5 0.5 0.5) { \translate #'(15.5 . -4) \bold "[3ª]"    \translate #'(25.5 . -4) \bold "[5ª]"
    \translate #'(35.5 . -4) \bold "[7ª]"    \translate #'(60 . -4) \bold "[12ª]" }

} }

 % ==========================================================
 % ====================  FIM FRET.  =========================
 % ==========================================================
% ==========================================================
 % ====================   TITULO  =========================
 % ==========================================================
  \markup {
   %{se colocar "\column" aqui dentro, as palavras ficarão empilhadas%} 
    { 
      \fill-line \bold \fontsize #7 {"Bracinho ou Mapinha (fretboard)"}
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
  %                                                    "𒊹" "Ｏ" "Ｏ" "⦿"  "◌"                      %
  % ============================================================================ 
\markup { \overlay {  
  % ============================================================================ 
                        %%%%%%%%%%%%%%%%%%%%%%%%
                        %===== NOME CORDAS =====
 \with-color #(rgb-color 0.5 0.5 0.5) {       
   
 \translate #'(92 . 19) \notami %{MI%} \translate #'(92 . 15) \notala %{LA%} \translate #'(92 . 11) \notare %{RÉ%}
 \translate #'(92 . 7)  \notasol %{SOL%} \translate #'(92 . 3)  \notasi %{SI%} \translate #'(92 . -1) \notami %{MI%}
 }
 
          % ==========================================================
          % ====================  POSIÇÃO O  =========================
          % ==========================================================
    
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| Mi 1 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
   \translate #'(86 . -1) \notafa \translate #'(81 . -1) \notafas \translate #'(76 . -1) \notasol 
   \translate #'(71 . -1) \notasols \translate #'(66 . -1)\notala \translate #'(61 . -1)\notalas
   \translate#'(56 . -1)\notasi \translate #'(51 . -1)\notado \translate #'(46 . -1)\notados
   \translate #'(41 . -1) \notare \translate #'(36 . -1) \notares \translate #'(31 . -1) \notami
   \translate#'(26 . -1) \notafa \translate #'(21 . -1) \notafas \translate #'(16 . -1) \notasol
   \translate #'(11 . -1) \notasols \translate #'(6  . -1) \notala \translate #'(1  . -1) \notalas
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| si 2 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    \translate #'(86 . 2.8) \notado \translate #'(81 . 2.8) \notados \translate #'(76 . 2.8) \notare
    \translate #'(71 . 2.8) \notares \translate #'(66 . 2.8) \notami \translate #'(61 . 2.8) \notafa
    \translate #'(56 . 2.8) \notafas \translate #'(51 . 2.8) \notasol \translate #'(46 . 2.8) \notasols
    \translate #'(41 . 2.8) \notala \translate #'(36 . 2.8) \notalas \translate #'(31 . 2.8) \notasi
    \translate #'(26 . 2.8) \notado \translate #'(21 . 2.8) \notados \translate #'(16 . 2.8) \notare
    \translate #'(11 . 2.8) \notares \translate #'(6  . 2.8) \notami \translate #'(1  . 2.8) \notafa
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| sol 3 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    \translate #'(86 . 6.8) \notasols \translate #'(81 . 6.8) \notala \translate #'(76 . 6.8) \notalas
    \translate #'(71 . 6.8) \notasi \translate #'(66 . 6.8) \notado \translate #'(61 . 6.8) \notados
    \translate #'(56 . 6.8) \notare \translate #'(51 . 6.8) \notares \translate #'(46 . 6.8) \notami
    \translate #'(41 . 6.8) \notafa \translate #'(36 . 6.8) \notafas \translate #'(31 . 6.8) \notasol
    \translate #'(26 . 6.8) \notasols \translate #'(21 . 6.8) \notala \translate #'(16 . 6.8) \notalas
    \translate #'(11 . 6.8) \notasi \translate #'(6  . 6.8) \notado \translate #'(1  . 6.8) \notados
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| ré 4 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    \translate #'(86 . 10.8) \notares \translate #'(81 . 10.8) \notami \translate #'(76 . 10.8) \notafa
    \translate #'(71 . 10.8) \notafas \translate #'(66 . 10.8) \notasol \translate #'(61 . 10.8) \notasols
    \translate #'(56 . 10.8) \notala \translate #'(51 . 10.8) \notalas \translate #'(46 . 10.8) \notasi
    \translate #'(41 . 10.8) \notado \translate #'(36 . 10.8) \notados \translate #'(31 . 10.8) \notare
    \translate #'(26 . 10.8) \notares \translate #'(21 . 10.8) \notami \translate #'(16 . 10.8) \notafa
    \translate #'(11 . 10.8) \notafas \translate #'(6  . 10.8) \notasol \translate #'(1  . 10.8) \notasols
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| la 5 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    \translate #'(86 . 14.8) \notalas  \translate #'(81 . 14.8)\notasi  \translate #'(76 . 14.8) \notado
    \translate #'(71 . 14.8) \notados  \translate #'(66 . 14.8) \notare  \translate #'(61 . 14.8) \notares
    \translate #'(56 . 14.8) \notami  \translate #'(51 . 14.8) \notafa  \translate #'(46 . 14.8) \notafas
    \translate #'(41 . 14.8) \notasol  \translate #'(36 . 14.8) \notasols  \translate #'(31 . 14.8) \notala
    \translate #'(26 . 14.8) \notalas  \translate #'(21 . 14.8) \notasi  \translate #'(16 . 14.8) \notado
    \translate #'(11 . 14.8) \notados  \translate #'(6  . 14.8) \notare  \translate #'(1  . 14.8) \notares
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| mi 6 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    \translate #'(86 . 18.8) \notafa  \translate #'(81 . 18.8) \notafas  \translate #'(76 . 18.8) \notasol
    \translate #'(71 . 18.8) \notasols  \translate #'(66 . 18.8) \notala  \translate #'(61 . 18.8) \notalas
    \translate #'(56 . 18.8) \notasi  \translate #'(51 . 18.8) \notado  \translate #'(46 . 18.8) \notados
    \translate #'(41 . 18.8) \notare  \translate #'(36 . 18.8) \notares  \translate #'(31 . 18.8) \notami
    \translate #'(26 . 18.8) \notafa  \translate #'(21 . 18.8) \notafas  \translate #'(16 . 18.8) \notasol
    \translate #'(11 . 18.8) \notasols  \translate #'(6  . 18.8) \notala  \translate #'(1  . 18.8) \notalas
 % ==========================================================
 % ====================  FRETBOARD  =========================
 % ==========================================================
    %=== Marcações ===
  %  \path #0.3 #'((moveto 0 0) (lineto 90 0) (lineto 90 20) (lineto 0 20) (closepath))
  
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
    
    %=== casas numeredas ===
  \with-color #(rgb-color 0.5 0.5 0.5) { \translate #'(75.5 . 23) \bold "[3ª]"    \translate #'(65.5 . 23) \bold "[5ª]"
    \translate #'(55.5 . 23) \bold "[7ª]"    \translate #'(30 . 23) \bold "[12ª]" }
  
  
}  }

 % ==========================================================
 % ====================  FIM FRET.  =========================
 % ==========================================================
 
 % ==========================================================
 % ====================   TEXTO DOIS  =========================
 % ==========================================================
 
  \markup {  %aqui funciona colocar o \vspace também.
    \column  { \vspace #2 
      \justify
        { \hspace #5 \with-color #(rgb-color 0 0 0) {Já o mapinha (ou bracinho) desenhado dessa forma abaixo,
          é ideal para quando estamos praticando. Assim, acompanhamos as notas enquanto executamos
          em nosso próprio instrumento, fazendo a leitura de baixo para cima e da esquerda para a direita.

        } }
      \vspace #2  % <-- funciona porque está dentro do column
    }
 %aqui finaliza \markup
  }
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

mark = \markup \fontsize #6 { "." }   %  marcação bolinha
  %                                                    "𒊹" "Ｏ" "Ｏ" "⦿"  "◌"                      %
% ============================================================================
\markup { \overlay {  
  % NOME CORDAS (X +5)
  \with-color #(rgb-color 0.5 0.5 0.5) {       
    \translate #'(0.5 . 19) \notami %{MI%} \translate #'(0.5 . 15) \notasi %{SI%} \translate #'(0.5 . 11) \notasol %{SOL%}
    \translate #'(0.5 . 7) \notare %{RÉ%}  \translate #'(0.5 . 3) \notala %{LA%}  \translate #'(0.5 . -1) \notami %{MI%}
  }

  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| Mi 1 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
  \translate #'(6 . 18.8) \notafa \translate #'(11 . 18.8) \notafas \translate #'(16 . 18.8) \notasol 
  \translate #'(21 . 18.8) \notasols \translate #'(26 . 18.8)\notala \translate #'(31 . 18.8)\notalas
  \translate#'(36 . 18.8)\notasi \translate #'(41 . 18.8) \notado \translate #'(46 . 18.8) \notados
  \translate #'(51 . 18.8) \notare \translate #'(56 . 18.8) \notares \translate #'(61 . 18.8) \notami
  \translate#'(66 . 18.8) \notafa \translate #'(71 . 18.8) \notafas \translate #'(76 . 18.8) \notasol
  \translate #'(81 . 18.8) \notasols \translate #'(86 . 18.8) \notala \translate #'(91 . 18.8) \notalas
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| si 2 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
  \translate #'(6 . 14.8) \notado \translate #'(11 . 14.8) \notados \translate #'(16 . 14.8) \notare
  \translate #'(21 . 14.8) \notares \translate #'(26 . 14.8) \notami \translate #'(31 . 14.8) \notafa
  \translate #'(36 . 14.8) \notafas \translate #'(41 . 14.8) \notasol \translate #'(46 . 14.8) \notasols
  \translate #'(51 . 14.8) \notala \translate #'(56 . 14.8) \notalas \translate #'(61 . 14.8) \notasi
  \translate #'(66 . 14.8) \notado \translate #'(71 . 14.8) \notados \translate #'(76 . 14.8) \notare
  \translate #'(81 . 14.8) \notares \translate #'(86 . 14.8) \notami \translate #'(91 . 14.8) \notafa
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| sol 3 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
  \translate #'(6 . 10.8) \notasols \translate #'(11 . 10.8) \notala \translate #'(16 . 10.8) \notalas
  \translate #'(21 . 10.8) \notasi \translate #'(26 . 10.8) \notado \translate #'(31 . 10.8) \notados
  \translate #'(36 . 10.8) \notare \translate #'(41 . 10.8) \notares \translate #'(46 . 10.8) \notami
  \translate #'(51 . 10.8) \notafa \translate #'(56 . 10.8) \notafas \translate #'(61 . 10.8) \notasol
  \translate #'(66 . 10.8) \notasols \translate #'(71 . 10.8) \notala \translate #'(76 . 10.8) \notalas
  \translate #'(81 . 10.8) \notasi \translate #'(86 . 10.8) \notado \translate #'(91 . 10.8) \notados
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| ré 4 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
  \translate #'(6 . 6.8) \notares \translate #'(11 . 6.8) \notami \translate #'(16 . 6.8) \notafa
  \translate #'(21 . 6.8) \notafas \translate #'(26 . 6.8) \notasol \translate #'(31 . 6.8) \notasols
  \translate #'(36 . 6.8) \notala \translate #'(41 . 6.8) \notalas \translate #'(46 . 6.8) \notasi
  \translate #'(51 . 6.8) \notado \translate #'(56 . 6.8) \notados \translate #'(61 . 6.8) \notare
  \translate #'(66 . 6.8) \notares \translate #'(71 . 6.8) \notami \translate #'(76 . 6.8) \notafa
  \translate #'(81 . 6.8) \notafas \translate #'(86 . 6.8) \notasol \translate #'(91 . 6.8) \notasols
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| la 5|%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
  \translate #'(6 . 2.8) \notalas  \translate #'(11 . 2.8)\notasi  \translate #'(16 . 2.8) \notado
  \translate #'(21 . 2.8) \notados  \translate #'(26 . 2.8) \notare  \translate #'(31 . 2.8) \notares
  \translate #'(36 . 2.8) \notami  \translate #'(41 . 2.8) \notafa  \translate #'(46 . 2.8) \notafas
  \translate #'(51 . 2.8) \notasol  \translate #'(56 . 2.8) \notasols  \translate #'(61 . 2.8) \notala
  \translate #'(66 . 2.8) \notalas  \translate #'(71 . 2.8) \notasi  \translate #'(76 . 2.8) \notado
  \translate #'(81 . 2.8) \notados  \translate #'(86 . 2.8) \notare  \translate #'(91 . 2.8) \notares
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| mi 6 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
  \translate #'(6 . -1) \notafa  \translate #'(11 . -1) \notafas  \translate #'(16 . -1) \notasol
  \translate #'(21 . -1) \notasols  \translate #'(26 . -1) \notala  \translate #'(31 . -1) \notalas
  \translate #'(36 . -1) \notasi  \translate #'(41 . -1) \notado  \translate #'(46 . -1) \notados
  \translate #'(51 . -1) \notare  \translate #'(56 . -1) \notares  \translate #'(61 . -1) \notami
  \translate #'(66 . -1) \notafa  \translate #'(71 . -1) \notafas  \translate #'(76 . -1) \notasol
  \translate #'(81 . -1) \notasols  \translate #'(86 . -1) \notala  \translate #'(91 . -1) \notalas
 
 % ==========================================================
 % ====================  FRETBOARD  =========================
 % ==========================================================
    %=== Marcações === 
  %  \path #0.3 #'((moveto 0 0) (lineto 90 0) (lineto 90 20) (lineto 0 20) (closepath))
  
  \translate #'(16.8 . 9.8) \mark    \translate #'(26.8 . 9.8) \mark
  \translate #'(36.8 . 9.8) \mark    \translate #'(46.8 . 9.8) \mark
  \translate #'(61.8 . 5.8) \mark    \translate #'(61.8 . 13.8) \mark
  \translate #'(76.8 . 9.8) \mark    \translate #'(86.8 . 9.8) \mark

   %=== Cordas === 
  \path #0.2 #'((moveto 5 0)  (lineto 95 0))   % corda 1
  \path #0.2 #'((moveto 5 4)  (lineto 95 4))   % corda 2
  \path #0.2 #'((moveto 5 8)  (lineto 95 8))   % corda 3
  \path #0.2 #'((moveto 5 12) (lineto 95 12))  % corda 4
  \path #0.2 #'((moveto 5 16) (lineto 95 16))  % corda 5
  \path #0.2 #'((moveto 5 20) (lineto 95 20)) % corda 6

   %=== nut === 
  \path #0.8 #'((moveto 4.8 0.3) (lineto 4.8 19.7))

   %=== trastes === 
  \path #0.2 #'((moveto 95 0) (lineto 95 20))
  \path #0.2 #'((moveto 90 0) (lineto 90 20))    \path #0.2 #'((moveto 85 0) (lineto 85 20))
  \path #0.2 #'((moveto 80 0) (lineto 80 20))    \path #0.2 #'((moveto 75 0) (lineto 75 20))
  \path #0.2 #'((moveto 70 0) (lineto 70 20))    \path #0.2 #'((moveto 65 0) (lineto 65 20))
  \path #0.2 #'((moveto 60 0) (lineto 60 20))    \path #0.2 #'((moveto 55 0) (lineto 55 20))
  \path #0.2 #'((moveto 50 0) (lineto 50 20))    \path #0.2 #'((moveto 45 0) (lineto 45 20))
  \path #0.2 #'((moveto 40 0) (lineto 40 20))    \path #0.2 #'((moveto 35 0) (lineto 35 20))
  \path #0.2 #'((moveto 30 0) (lineto 30 20))    \path #0.2 #'((moveto 25 0) (lineto 25 20))
  \path #0.2 #'((moveto 20 0) (lineto 20 20))    \path #0.2 #'((moveto 15 0) (lineto 15 20))
  \path #0.2 #'((moveto 10 0) (lineto 10 20))    

  %=== casas numeredas ===
  \with-color #(rgb-color 0.5 0.5 0.5) { \translate #'(15.5 . -4) \bold "[3ª]"    \translate #'(25.5 . -4) \bold "[5ª]"
    \translate #'(35.5 . -4) \bold "[7ª]"    \translate #'(60 . -4) \bold "[12ª]" }

} }

 % ==========================================================
 % ====================  FIM FRET.  =========================
 % ==========================================================
 % ==========================================================
 % ====================   TEXTO TRÊS  =========================
 % ==========================================================
 
  \markup {  %aqui funciona colocar o \vspace também.
    \column  { \vspace #2 
      \justify
        { \hspace #5 \with-color #(rgb-color 0 0 0) {Agora experimente o mapinha com uma
                                       marcação intuitiva para estudos.

        } }
      \vspace #2  % <-- funciona porque está dentro do column
    }
 %aqui finaliza \markup
  }
%
%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% ==========================================================
% ====================  ALTERADOR  =========================
% ==========================================================
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

notado = \markup  \halign #-1 \raise #0.2 \bold \fontsize #3 { "Ｏ" } %   DÓ
notados = \markup \halign #-0.8 \raise #0.3 \fontsize #1.5 { "" }
notare = \markup \halign #-1.1 \raise #0.4 \fontsize #1.5 { "𒊹" }   %   RÉ
notares = \markup \halign #-1.1 \raise #0.3 \fontsize #1.5 { "" }
notami = \markup \halign #-1.1 \raise #0.4 \fontsize #1.5 { "𒊹" }  %   MI
notafa = \markup \halign #-1.1 \raise #0.4 \fontsize #1.5 { "𒊹" }   %   FA
notafas = \markup \halign #-1.1 \raise #0.3 \fontsize #1.5  { "" }
notasol = \markup \halign #-1.1 \raise #0.4 \fontsize #1.5 { "𒊹" }  %   SOL
notasols = \markup \halign #-1.1 \raise #0.3 \fontsize #1.5 { "" }
notala = \markup \halign #-1.1 \raise #0.4 \fontsize #1.5 { "𒊹" }   %   LA
notalas = \markup \halign #-1.1 \raise #0.3 \fontsize #1.5 { "" }
notasi = \markup \halign #-1.1 \raise #0.4 \fontsize #1.5 { "𒊹" }   %   SI

mark = \markup \fontsize #6 { "." }   %  marcação bolinha

  %       "𒊹" => halign -1.1 raise 0.4  || "Ｏ" => halign -1 raise 0.2              "Ｏ" "⦿"  "◌"    %
% ============================================================================
\markup { \overlay {  
  % NOME CORDAS (X +5)
  \with-color #(rgb-color 0.5 0.5 0.5) {       
    \translate #'(0.5 . 19) \notami %{MI%} \translate #'(0.5 . 15) \notasi %{SI%} \translate #'(0.5 . 11) \notasol %{SOL%}
    \translate #'(0.5 . 7) \notare %{RÉ%}  \translate #'(0.5 . 3) \notala %{LA%}  \translate #'(0.5 . -1) \notami %{MI%}
  }

  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| Mi 1 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
  \translate #'(6 . 18.8) \notafa \translate #'(11 . 18.8) \notafas \translate #'(16 . 18.8) \notasol 
  \translate #'(21 . 18.8) \notasols \translate #'(26 . 18.8)\notala \translate #'(31 . 18.8)\notalas
  \translate#'(36 . 18.8)\notasi \translate #'(41 . 18.8) \notado \translate #'(46 . 18.8) \notados
  \translate #'(51 . 18.8) \notare \translate #'(56 . 18.8) \notares \translate #'(61 . 18.8) \notami
  \translate#'(66 . 18.8) \notafa \translate #'(71 . 18.8) \notafas \translate #'(76 . 18.8) \notasol
  \translate #'(81 . 18.8) \notasols \translate #'(86 . 18.8) \notala \translate #'(91 . 18.8) \notalas
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| si 2 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
  \translate #'(6 . 14.8) \notado \translate #'(11 . 14.8) \notados \translate #'(16 . 14.8) \notare
  \translate #'(21 . 14.8) \notares \translate #'(26 . 14.8) \notami \translate #'(31 . 14.8) \notafa
  \translate #'(36 . 14.8) \notafas \translate #'(41 . 14.8) \notasol \translate #'(46 . 14.8) \notasols
  \translate #'(51 . 14.8) \notala \translate #'(56 . 14.8) \notalas \translate #'(61 . 14.8) \notasi
  \translate #'(66 . 14.8) \notado \translate #'(71 . 14.8) \notados \translate #'(76 . 14.8) \notare
  \translate #'(81 . 14.8) \notares \translate #'(86 . 14.8) \notami \translate #'(91 . 14.8) \notafa
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| sol 3 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
  \translate #'(6 . 10.8) \notasols \translate #'(11 . 10.8) \notala \translate #'(16 . 10.8) \notalas
  \translate #'(21 . 10.8) \notasi \translate #'(26 . 10.8) \notado \translate #'(31 . 10.8) \notados
  \translate #'(36 . 10.8) \notare \translate #'(41 . 10.8) \notares \translate #'(46 . 10.8) \notami
  \translate #'(51 . 10.8) \notafa \translate #'(56 . 10.8) \notafas \translate #'(61 . 10.8) \notasol
  \translate #'(66 . 10.8) \notasols \translate #'(71 . 10.8) \notala \translate #'(76 . 10.8) \notalas
  \translate #'(81 . 10.8) \notasi \translate #'(86 . 10.8) \notado \translate #'(91 . 10.8) \notados
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| ré 4 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
  \translate #'(6 . 6.8) \notares \translate #'(11 . 6.8) \notami \translate #'(16 . 6.8) \notafa
  \translate #'(21 . 6.8) \notafas \translate #'(26 . 6.8) \notasol \translate #'(31 . 6.8) \notasols
  \translate #'(36 . 6.8) \notala \translate #'(41 . 6.8) \notalas \translate #'(46 . 6.8) \notasi
  \translate #'(51 . 6.8) \notado \translate #'(56 . 6.8) \notados \translate #'(61 . 6.8) \notare
  \translate #'(66 . 6.8) \notares \translate #'(71 . 6.8) \notami \translate #'(76 . 6.8) \notafa
  \translate #'(81 . 6.8) \notafas \translate #'(86 . 6.8) \notasol \translate #'(91 . 6.8) \notasols
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| la 5|%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
  \translate #'(6 . 2.8) \notalas  \translate #'(11 . 2.8)\notasi  \translate #'(16 . 2.8) \notado
  \translate #'(21 . 2.8) \notados  \translate #'(26 . 2.8) \notare  \translate #'(31 . 2.8) \notares
  \translate #'(36 . 2.8) \notami  \translate #'(41 . 2.8) \notafa  \translate #'(46 . 2.8) \notafas
  \translate #'(51 . 2.8) \notasol  \translate #'(56 . 2.8) \notasols  \translate #'(61 . 2.8) \notala
  \translate #'(66 . 2.8) \notalas  \translate #'(71 . 2.8) \notasi  \translate #'(76 . 2.8) \notado
  \translate #'(81 . 2.8) \notados  \translate #'(86 . 2.8) \notare  \translate #'(91 . 2.8) \notares
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| mi 6 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
  \translate #'(6 . -1) \notafa  \translate #'(11 . -1) \notafas  \translate #'(16 . -1) \notasol
  \translate #'(21 . -1) \notasols  \translate #'(26 . -1) \notala  \translate #'(31 . -1) \notalas
  \translate #'(36 . -1) \notasi  \translate #'(41 . -1) \notado  \translate #'(46 . -1) \notados
  \translate #'(51 . -1) \notare  \translate #'(56 . -1) \notares  \translate #'(61 . -1) \notami
  \translate #'(66 . -1) \notafa  \translate #'(71 . -1) \notafas  \translate #'(76 . -1) \notasol
  \translate #'(81 . -1) \notasols  \translate #'(86 . -1) \notala  \translate #'(91 . -1) \notalas
 
 % ==========================================================
 % ====================  FRETBOARD  =========================
 % ==========================================================
    %=== Marcações === 
  %  \path #0.3 #'((moveto 0 0) (lineto 90 0) (lineto 90 20) (lineto 0 20) (closepath))
  
  \translate #'(16.8 . 9.8) \mark    \translate #'(26.8 . 9.8) \mark
  \translate #'(36.8 . 9.8) \mark    \translate #'(46.8 . 9.8) \mark
  \translate #'(61.8 . 5.8) \mark    \translate #'(61.8 . 13.8) \mark
  \translate #'(76.8 . 9.8) \mark    \translate #'(86.8 . 9.8) \mark

   %=== Cordas === 
  \path #0.2 #'((moveto 5 0)  (lineto 95 0))   % corda 1
  \path #0.2 #'((moveto 5 4)  (lineto 95 4))   % corda 2
  \path #0.2 #'((moveto 5 8)  (lineto 95 8))   % corda 3
  \path #0.2 #'((moveto 5 12) (lineto 95 12))  % corda 4
  \path #0.2 #'((moveto 5 16) (lineto 95 16))  % corda 5
  \path #0.2 #'((moveto 5 20) (lineto 95 20)) % corda 6

   %=== nut === 
  \path #0.8 #'((moveto 4.8 0.3) (lineto 4.8 19.7))

   %=== trastes === 
  \path #0.2 #'((moveto 95 0) (lineto 95 20))
  \path #0.2 #'((moveto 90 0) (lineto 90 20))    \path #0.2 #'((moveto 85 0) (lineto 85 20))
  \path #0.2 #'((moveto 80 0) (lineto 80 20))    \path #0.2 #'((moveto 75 0) (lineto 75 20))
  \path #0.2 #'((moveto 70 0) (lineto 70 20))    \path #0.2 #'((moveto 65 0) (lineto 65 20))
  \path #0.2 #'((moveto 60 0) (lineto 60 20))    \path #0.2 #'((moveto 55 0) (lineto 55 20))
  \path #0.2 #'((moveto 50 0) (lineto 50 20))    \path #0.2 #'((moveto 45 0) (lineto 45 20))
  \path #0.2 #'((moveto 40 0) (lineto 40 20))    \path #0.2 #'((moveto 35 0) (lineto 35 20))
  \path #0.2 #'((moveto 30 0) (lineto 30 20))    \path #0.2 #'((moveto 25 0) (lineto 25 20))
  \path #0.2 #'((moveto 20 0) (lineto 20 20))    \path #0.2 #'((moveto 15 0) (lineto 15 20))
  \path #0.2 #'((moveto 10 0) (lineto 10 20))    

  %=== casas numeredas ===
  \with-color #(rgb-color 0.5 0.5 0.5) { \translate #'(15.5 . -4) \bold "[3ª]"    \translate #'(25.5 . -4) \bold "[5ª]"
    \translate #'(35.5 . -4) \bold "[7ª]"    \translate #'(60 . -4) \bold "[12ª]" }

} }

 % ==========================================================
 % ====================  FIM FRET.  =========================
 % ==========================================================
