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
  
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%   BRACINHO BAIXO DE CINCO %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% ============================================================================
% ============================  ALTERADOR  ===========================================  ALTERADOR =======
       % ==========================================================
 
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
% ======================================================================================  INÍCIO  ======   
\markup { \translate #'(0 . 0) \overlay {
%========  NOME CORDAS  =======================================
 \with-color #(rgb-color 0.5 0.5 0.5) {       
   
 \translate #'(92 . 23) \notasi %{MI%}
 \translate #'(92 . 19) \notami %{MI%} \translate #'(92 . 15) \notala %{LA%}
 \translate #'(92 . 11)\notare %{RÉ%} \translate #'(92 . 7)  \notasol %{SOL%} 
 }
 % ==========================================================
 % ====================  FRETBOARD  =========================
%===================================================================================== FRETBOARD =====
    %=== Marcações ===
 \with-color #'(0.6 0.6 0.6) {
  
    \translate #'(76.8 . 21.5) \mark    \translate #'(66.8 . 21.5) \mark
    \translate #'(56.8 . 21.5) \mark    \translate #'(46.8 . 21.5) \mark
    \translate #'(31.8 . 21.5) \halign #-0.6 \fontsize #2 \bold ". ."
    \translate #'(16.8 . 21.5) \mark    \translate #'(6.8 . 21.5) \mark

    %===== CORDAS =====

    \path #0.2 #'((moveto 0 8)  (lineto 90 8))   % corda 3
    \path #0.3 #'((moveto 0 12) (lineto 90 12))  % corda 4
    \path #0.4 #'((moveto 0 16) (lineto 90 16))  % corda 5
    \path #0.5 #'((moveto 0 20) (lineto 90 20)) % corda 6 (opcional visual)
    \path #0.6 #'((moveto 0 24) (lineto 90 24))

    %===== NUT =====
    \path #0.8 #'((moveto 90.3 8.3) (lineto 90.3 23.7))

    %===== TRASTES =====
    \path #0.3 #'((moveto 85 8) (lineto 85 24))    \path #0.3 #'((moveto 80 8) (lineto 80 24)) % 1 e 2
    \path #0.3 #'((moveto 75 8) (lineto 75 24))    \path #0.3 #'((moveto 70 8) (lineto 70 24)) % 3 e 4
    \path #0.3 #'((moveto 65 8) (lineto 65 24))    \path #0.3 #'((moveto 60 8) (lineto 60 24)) % 5 e 6
    \path #0.3 #'((moveto 55 8) (lineto 55 24))    \path #0.3 #'((moveto 50 8) (lineto 50 24)) % 7 e 8
    \path #0.3 #'((moveto 45 8) (lineto 45 24))    \path #0.3 #'((moveto 40 8) (lineto 40 24)) % 9 e 10
    \path #0.3 #'((moveto 35 8) (lineto 35 24))    \path #0.3 #'((moveto 30 8) (lineto 30 24)) % 11 e 12
    \path #0.3 #'((moveto 25 8) (lineto 25 24))    \path #0.3 #'((moveto 20 8) (lineto 20 24)) % 13 e 14
    \path #0.3 #'((moveto 15 8) (lineto 15 24))    \path #0.3 #'((moveto 10 8) (lineto 10 24)) % 15 e 16
    \path #0.3 #'((moveto 5 8)  (lineto 5 24))     \path #0.3 #'((moveto 0 8)  (lineto 0 24))  % 17 e 18
    
 }  
    %=== casas numeredas ===
\with-color #(rgb-color 0.5 0.5 0.5) \bold { \translate #'(75.5 . 27) "[3ª]" \translate #'(65.5 . 27) "[5ª]"
    \translate #'(55.5 . 27) "[7ª]"    \translate #'(30 . 27) "[12ª]" }
 
          % ==========================================================
          % ====================  POSIÇÃO O  =========================
%=====================================================================================     POSIÇÃO O    =====
    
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
       %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| si 7 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    \translate #'(86 . 22.8) \notado \translate #'(81 . 22.8) \notados \translate #'(76 . 22.8) \notare
    \translate #'(71 . 22.8) \notares \translate #'(66 . 22.8) \notami \translate #'(61 . 22.8) \notafa
    \translate #'(56 . 22.8) \notafas \translate #'(51 . 22.8) \notasol \translate #'(46 . 22.8) \notasols
    \translate #'(41 . 22.8) \notala \translate #'(36 . 22.8) \notalas \translate #'(31 . 22.8) \notasi
    \translate #'(26 . 22.8) \notado \translate #'(21 . 22.8) \notados \translate #'(16 . 22.8) \notare
    \translate #'(11 . 22.8) \notares \translate #'(6  . 22.8) \notami \translate #'(1  . 22.8) \notafa
  
}  }


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%        FIM       %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%======   FIM   =====
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
 

  \markup {  %aqui funciona colocar o \vspace também.
    \column  { \vspace #0 
      \justify
        { \hspace #5 \with-color #(rgb-color 0 0 0) {Já o mapinha (ou bracinho) desenhado dessa forma abaixo,
          é ideal para quando estamos praticando. Assim, acompanhamos as notas enquanto executamos
          em nosso próprio instrumento, fazendo a leitura de baixo para cima e da esquerda para a direita.

  } } \vspace #1 }
  } %aqui finaliza \markup
  


%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%  INVERTIDO  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%   BRACINHO BAIXO DE CINCO %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% ============================================================================
% ============================  ALTERADOR  ===========================================  ALTERADOR =======
       % ==========================================================
 
    notado = \markup  \halign #-0.7 \raise #0.3 \bold \fontsize #3 { "Dó" } %   DÓ
    notados = \markup \halign #-0.8 \raise #0.3 \fontsize #1.5 { "" }
    notare = \markup \halign #-1 \raise #0.3 \fontsize #1.5 { "Ré" }   %   RÉ
    notares = \markup \halign #-1 \raise #0.3 \fontsize #1.5 { "" }
    notami = \markup \halign #-1 \raise #0.3 \fontsize #1.5 { "Mi" }  %   MI
    notafa = \markup \halign #-1 \raise #0.3 \fontsize #1.5 { "Fa" }   %   FA
    notafas = \markup \halign #-1 \raise #0.3 \fontsize #1.5  { "" }
    notasol = \markup \halign #-0.8 \raise #0.3 \fontsize #1.5 { "Sol" }  %   SOL
    notasols = \markup \halign #-1 \raise #0.3 \fontsize #1.5 { "" }
    notala = \markup \halign #-1 \raise #0.3 \fontsize #1.5 { "La" }   %   LA
    notalas = \markup \halign #-1 \raise #0.3 \fontsize #1.5 { "" }
    notasi = \markup \halign #-1.2 \raise #0.3 \fontsize #1.5 { "Si" }   %   SI

    
mark = \markup \fontsize #6 { "." }   %   SI
  %                                                    "𒊹" "Ｏ" "Ｏ" "⦿"  "◌"       
% ======================================================================================  INÍCIO  ======   
\markup { \translate #'(5 . 0) \overlay {
%========  NOME CORDAS  ======================================
 \with-color #(rgb-color 0.5 0.5 0.5) {       
   
 \translate #'(-5 . 2.8) \notasi %{SI%}
 \translate #'(-5 . 6.8) \notami %{MI%} \translate #'(-5 . 10.8) \notala %{LA%}
 \translate #'(-5 . 14.8) \notare %{RÉ%} \translate #'(-5 . 18.8) \notasol %{SOL%} 
 }
 % ==========================================================
 % ====================  FRETBOARD  =========================
%===================================================================================== FRETBOARD =====
    %=== Marcações ===
 \with-color #'(0.6 0.6 0.6) {
  
\translate #'(11.8 . 5.5) \mark    \translate #'(21.8 . 5.5) \mark
\translate #'(31.8 . 5.5) \mark    \translate #'(41.8 . 5.5) \mark
\translate #'(56.8 . 5.5) \halign #-0.6 \fontsize #2 \bold ". ."
\translate #'(71.8 . 5.5) \mark    \translate #'(81.8 . 5.5) \mark

    %===== CORDAS =====
    \path #0.6 #'((moveto 0 4) (lineto 90 4))    % corda 1
    \path #0.5 #'((moveto 0 8)  (lineto 90 8))   % corda 2
    \path #0.4 #'((moveto 0 12) (lineto 90 12))  % corda 3
    \path #0.3 #'((moveto 0 16) (lineto 90 16))  % corda 4
    \path #0.2 #'((moveto 0 20) (lineto 90 20))  % corda 5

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
\with-color #(rgb-color 0.5 0.5 0.5) \bold { \translate #'(10.8 . -1) "[3ª]" 
\translate #'(20.8 . -1) "[5ª]" \translate #'(30.8 . -1) "[7ª]" \translate #'(55.1 . -1) "[12ª]" 
}
           % ==========================================================
          % ====================  POSIÇÃO O  =========================
%=====================================================================================     POSIÇÃO O    =====
    
     %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| sol 1 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\translate #'(1 . 18.8) \notasols \translate #'(6 . 18.8) \notala \translate #'(11 . 18.8) \notalas
\translate #'(16 . 18.8) \notasi  \translate #'(21 . 18.8) \notado \translate #'(26 . 18.8) \notados
\translate #'(31 . 18.8) \notare \translate #'(36 . 18.8) \notares \translate #'(41 . 18.8) \notami
\translate #'(46 . 18.8) \notafa \translate #'(51 . 18.8) \notafas \translate #'(56 . 18.8) \notasol
\translate #'(61 . 18.8) \notasols \translate #'(66 . 18.8) \notala \translate #'(71 . 18.8) \notalas
\translate #'(76 . 18.8) \notasi \translate #'(81 . 18.8) \notado \translate #'(86 . 18.8) \notados

   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| ré 2 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\translate #'(1 . 14.8) \notares \translate #'(6 . 14.8) \notami \translate #'(11 . 14.8) \notafa
\translate #'(16 . 14.8) \notafas \translate #'(21 . 14.8) \notasol \translate #'(26 . 14.8) \notasols
\translate #'(31 . 14.8) \notala \translate #'(36 . 14.8) \notalas \translate #'(41 . 14.8) \notasi
\translate #'(46 . 14.8) \notado \translate #'(51 . 14.8) \notados \translate #'(56 . 14.8) \notare
\translate #'(61 . 14.8) \notares \translate #'(66 . 14.8) \notami \translate #'(71 . 14.8) \notafa
\translate #'(76 . 14.8) \notafas \translate #'(81 . 14.8) \notasol \translate #'(86 . 14.8) \notasols

   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| la 5 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\translate #'(1 . 10.8) \notalas  \translate #'(6 . 10.8) \notasi  \translate #'(11 . 10.8) \notado
\translate #'(16 . 10.8) \notados  \translate #'(21 . 10.8) \notare  \translate #'(26 . 10.8) \notares
\translate #'(31 . 10.8) \notami  \translate #'(36 . 10.8) \notafa  \translate #'(41 . 10.8) \notafas
\translate #'(46 . 10.8) \notasol  \translate #'(51 . 10.8) \notasols  \translate #'(56 . 10.8) \notala
\translate #'(61 . 10.8) \notalas \translate #'(66 . 10.8) \notasi  \translate #'(71 . 10.8) \notado
\translate #'(76 . 10.8) \notados  \translate #'(81 . 10.8) \notare  \translate #'(86 . 10.8) \notares

   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| mi 6 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\translate #'(1 . 6.8) \notafa  \translate #'(6 . 6.8) \notafas  \translate #'(11 . 6.8) \notasol
\translate #'(16 . 6.8) \notasols  \translate #'(21 . 6.8) \notala  \translate #'(26 . 6.8) \notalas
\translate #'(31 . 6.8) \notasi  \translate #'(36 . 6.8) \notado  \translate #'(41 . 6.8) \notados
\translate #'(46 . 6.8) \notare  \translate #'(51 . 6.8) \notares  \translate #'(56 . 6.8) \notami
\translate #'(61 . 6.8) \notafa  \translate #'(66 . 6.8) \notafas  \translate #'(71 . 6.8) \notasol
\translate #'(76 . 6.8) \notasols  \translate #'(81 . 6.8) \notala  \translate #'(86 . 6.8) \notalas

   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| si 7 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\translate #'(1 . 2.8) \notado \translate #'(6 . 2.8) \notados \translate #'(11 . 2.8) \notare
\translate #'(16 . 2.8) \notares \translate #'(21 . 2.8) \notami \translate #'(26 . 2.8) \notafa
\translate #'(31 . 2.8) \notafas \translate #'(36 . 2.8) \notasol \translate #'(41 . 2.8) \notasols
\translate #'(46 . 2.8) \notala \translate #'(51 . 2.8) \notalas \translate #'(56 . 2.8) \notasi
\translate #'(61 . 2.8) \notado \translate #'(66 . 2.8) \notados \translate #'(71 . 2.8) \notare
\translate #'(76 . 2.8) \notares \translate #'(81 . 2.8) \notami \translate #'(86 . 2.8) \notafa  

  } % fim overlay
} % fim translate

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%        FIM       %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%======   FIM   =====
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

  \markup {  %aqui funciona colocar o \vspace também.
    \column  { \vspace #2 
      \justify
        { \hspace #5 \with-color #(rgb-color 0 0 0) {Agora experimente o mapinha com uma
                                       marcação intuitiva para estudos.
  } } \vspace #2 }
  } %aqui finaliza \markup
  
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%  INVERTIDO  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%   BRACINHO BAIXO DE CINCO %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% ============================================================================
% ============================  ALTERADOR  ===========================================  ALTERADOR =======
       % ==========================================================
 
    notado = \markup  \halign #-1 \raise #0.3 \bold \fontsize #3 { "𒊹" } %   DÓ
    notados = \markup \halign #-1.2 \raise #0.3 \fontsize #1.5 { "" }
    notare = \markup \halign #-1.2 \raise #0.3 \fontsize #1.5 { "Ｏ" }   %   RÉ
    notares = \markup \halign #-1.2 \raise #0.3 \fontsize #1.5 { "" }
    notami = \markup \halign #-1.2 \raise #0.3 \fontsize #1.5 { "Ｏ" }  %   MI
    notafa = \markup \halign #-1.2 \raise #0.3 \fontsize #1.5 { "Ｏ" }   %   FA
    notafas = \markup \halign #-1.2 \raise #0.3 \fontsize #1.5  { "" }
    notasol = \markup \halign #-1.2 \raise #0.3 \fontsize #1.5 { "Ｏ" }  %   SOL
    notasols = \markup \halign #-1.2 \raise #0.3 \fontsize #1.5 { "" }
    notala = \markup \halign #-1.2 \raise #0.3 \fontsize #1.5 { "Ｏ" }   %   LA
    notalas = \markup \halign #-1.2 \raise #0.3 \fontsize #1.5 { "" }
    notasi = \markup \halign #-1.2 \raise #0.3 \fontsize #1.5 { "Ｏ" }   %   SI

    
mark = \markup \fontsize #6 { "." }   %   SI
  %                                                    "𒊹" "Ｏ" "Ｏ" "⦿"  "◌"       
% ======================================================================================  INÍCIO  ======   
\markup { \translate #'(5 . 0) \overlay {
%========  NOME CORDAS  ======================================
 \with-color #(rgb-color 0.5 0.5 0.5) {       
   
 \translate #'(-5 . 2.8) \notasi %{SI%}
 \translate #'(-5 . 6.8) \notami %{MI%} \translate #'(-5 . 10.8) \notala %{LA%}
 \translate #'(-5 . 14.8) \notare %{RÉ%} \translate #'(-5 . 18.8) \notasol %{SOL%} 
 }
 % ==========================================================
 % ====================  FRETBOARD  =========================
%===================================================================================== FRETBOARD =====
    %=== Marcações ===
 \with-color #'(0.6 0.6 0.6) {
  
\translate #'(11.8 . 5.5) \mark    \translate #'(21.8 . 5.5) \mark
\translate #'(31.8 . 5.5) \mark    \translate #'(41.8 . 5.5) \mark
\translate #'(56.8 . 5.5) \halign #-0.6 \fontsize #2 \bold ". ."
\translate #'(71.8 . 5.5) \mark    \translate #'(81.8 . 5.5) \mark

    %===== CORDAS =====
    \path #0.6 #'((moveto 0 4) (lineto 90 4))    % corda 1
    \path #0.5 #'((moveto 0 8)  (lineto 90 8))   % corda 2
    \path #0.4 #'((moveto 0 12) (lineto 90 12))  % corda 3
    \path #0.3 #'((moveto 0 16) (lineto 90 16))  % corda 4
    \path #0.2 #'((moveto 0 20) (lineto 90 20))  % corda 5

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
\with-color #(rgb-color 0.5 0.5 0.5) \bold { \translate #'(10.8 . -1) "[3ª]" 
\translate #'(20.8 . -1) "[5ª]" \translate #'(30.8 . -1) "[7ª]" \translate #'(55.1 . -1) "[12ª]" 
}
           % ==========================================================
          % ====================  POSIÇÃO O  =========================
%=====================================================================================     POSIÇÃO O    =====
    
     %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| sol 1 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\translate #'(1 . 18.8) \notasols \translate #'(6 . 18.8) \notala \translate #'(11 . 18.8) \notalas
\translate #'(16 . 18.8) \notasi  \translate #'(21 . 18.8) \notado \translate #'(26 . 18.8) \notados
\translate #'(31 . 18.8) \notare \translate #'(36 . 18.8) \notares \translate #'(41 . 18.8) \notami
\translate #'(46 . 18.8) \notafa \translate #'(51 . 18.8) \notafas \translate #'(56 . 18.8) \notasol
\translate #'(61 . 18.8) \notasols \translate #'(66 . 18.8) \notala \translate #'(71 . 18.8) \notalas
\translate #'(76 . 18.8) \notasi \translate #'(81 . 18.8) \notado \translate #'(86 . 18.8) \notados

   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| ré 2 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\translate #'(1 . 14.8) \notares \translate #'(6 . 14.8) \notami \translate #'(11 . 14.8) \notafa
\translate #'(16 . 14.8) \notafas \translate #'(21 . 14.8) \notasol \translate #'(26 . 14.8) \notasols
\translate #'(31 . 14.8) \notala \translate #'(36 . 14.8) \notalas \translate #'(41 . 14.8) \notasi
\translate #'(46 . 14.8) \notado \translate #'(51 . 14.8) \notados \translate #'(56 . 14.8) \notare
\translate #'(61 . 14.8) \notares \translate #'(66 . 14.8) \notami \translate #'(71 . 14.8) \notafa
\translate #'(76 . 14.8) \notafas \translate #'(81 . 14.8) \notasol \translate #'(86 . 14.8) \notasols

   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| la 5 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\translate #'(1 . 10.8) \notalas  \translate #'(6 . 10.8) \notasi  \translate #'(11 . 10.8) \notado
\translate #'(16 . 10.8) \notados  \translate #'(21 . 10.8) \notare  \translate #'(26 . 10.8) \notares
\translate #'(31 . 10.8) \notami  \translate #'(36 . 10.8) \notafa  \translate #'(41 . 10.8) \notafas
\translate #'(46 . 10.8) \notasol  \translate #'(51 . 10.8) \notasols  \translate #'(56 . 10.8) \notala
\translate #'(61 . 10.8) \notalas \translate #'(66 . 10.8) \notasi  \translate #'(71 . 10.8) \notado
\translate #'(76 . 10.8) \notados  \translate #'(81 . 10.8) \notare  \translate #'(86 . 10.8) \notares

   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| mi 6 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\translate #'(1 . 6.8) \notafa  \translate #'(6 . 6.8) \notafas  \translate #'(11 . 6.8) \notasol
\translate #'(16 . 6.8) \notasols  \translate #'(21 . 6.8) \notala  \translate #'(26 . 6.8) \notalas
\translate #'(31 . 6.8) \notasi  \translate #'(36 . 6.8) \notado  \translate #'(41 . 6.8) \notados
\translate #'(46 . 6.8) \notare  \translate #'(51 . 6.8) \notares  \translate #'(56 . 6.8) \notami
\translate #'(61 . 6.8) \notafa  \translate #'(66 . 6.8) \notafas  \translate #'(71 . 6.8) \notasol
\translate #'(76 . 6.8) \notasols  \translate #'(81 . 6.8) \notala  \translate #'(86 . 6.8) \notalas

   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| si 7 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\translate #'(1 . 2.8) \notado \translate #'(6 . 2.8) \notados \translate #'(11 . 2.8) \notare
\translate #'(16 . 2.8) \notares \translate #'(21 . 2.8) \notami \translate #'(26 . 2.8) \notafa
\translate #'(31 . 2.8) \notafas \translate #'(36 . 2.8) \notasol \translate #'(41 . 2.8) \notasols
\translate #'(46 . 2.8) \notala \translate #'(51 . 2.8) \notalas \translate #'(56 . 2.8) \notasi
\translate #'(61 . 2.8) \notado \translate #'(66 . 2.8) \notados \translate #'(71 . 2.8) \notare
\translate #'(76 . 2.8) \notares \translate #'(81 . 2.8) \notami \translate #'(86 . 2.8) \notafa  

  } % fim overlay
} % fim translate

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%        FIM       %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%======   FIM   =====
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%  