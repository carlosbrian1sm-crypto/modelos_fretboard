\version "2.24.4"

\paper { 
  top-margin = 12\mm
  bottom-margin = 20\mm
  left-margin = 20\mm
  right-margin = 20\mm
  oddHeaderMarkup = \markup { \hspace #40 \fontsize #-2 { Cabeçalho da Página } }
  oddFooterMarkup = \markup { \hspace #40 \fontsize #-2 { Rodapé da Página } }
  
} 
 % ==========================================================
 % ====================   TITULO  =========================
 % ==========================================================
  \markup {
   %{se colocar "\column" aqui dentro, as palavras ficarão empilhadas%} 
    { 
      \hspace #35 \center-align \bold \fontsize #8 {Título Principal}
      \vspace #2 %esse espace está para atrás do título.
    }
  }

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
% ==========================================================
% ====================  ALTERADOR  =========================
% ==========================================================
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

notado = \markup  \halign #-0.7 \raise #0.4 \bold \fontsize #3 { "Dó" } %   DÓ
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

% --- Scheme helper: aplica a inversão solicitada ---
% X: direita->esquerda  (86 -> 1, 81 -> 6, 76 -> 11, ...)
% Y: inverte as 6 linhas das cordas: -1 <-> 18.8, 2.8 <-> 14.8, 6.8 <-> 10.8, ...
#(define standard-ys '(-1 2.8 6.8 10.8 14.8 18.8))
#(define flipped-ys '(18.8 14.8 10.8 6.8 2.8 -1))

#(define (find-flip-y y tol)
   "Se y estiver próximo de uma das posições-padrão das cordas, retorna o valor invertido correspondente; caso contrário, #f."
   (let loop ((s standard-ys) (f flipped-ys))
     (if (null? s)
         #f
         (if (< (abs (- y (car s))) tol)
             (car f)
             (loop (cdr s) (cdr f))))))

#(define (flip-coords x y)
   "Retorna um par (X' . Y') aplicando as regras de inversão:
    X' = 87 - X  (mapeamento que transforma 86->1,81->6,...)
    Y' = lookup reverso para as 6 posições de corda; senão, simetria em torno do centro (usa 17.6 - y)."
   (let* ((newx (- 87 x))
          (mapped-y (find-flip-y y 0.25))
          (newy (if mapped-y mapped-y (- 17.6 y))))
     (cons newx newy)))

% ============================================================================ 
\markup { \overlay {  
  % ============================================================================ 
                        %%%%%%%%%%%%%%%%%%%%%%%%
                        %===== NOME CORDAS =====
 \with-color #(rgb-color 0.5 0.5 0.5) {       
   
 \translate #(flip-coords 92 19) \notami %{MI%} \translate #(flip-coords 92 15) \notala %{LA%} \translate #(flip-coords 92 11) \notare %{RÉ%}
 \translate #(flip-coords 92 7)  \notasol %{SOL%} \translate #(flip-coords 92 3)  \notasi %{SI%} \translate #(flip-coords 92 -1) \notami %{MI%}
 }
 
          % ==========================================================
          % ====================  POSIÇÃO O  =========================
          % ==========================================================
    
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| Mi 1 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
   \translate #(flip-coords 86 -1) \notafa \translate #(flip-coords 81 -1) \notafas \translate #(flip-coords 76 -1) \notasol 
   \translate #(flip-coords 71 -1) \notasols \translate #(flip-coords 66 -1)\notala \translate #(flip-coords 61 -1)\notalas
   \translate #(flip-coords 56 -1)\notasi \translate #(flip-coords 51 -1)\notado \translate #(flip-coords 46 -1)\notados
   \translate #(flip-coords 41 -1) \notare \translate #(flip-coords 36 -1) \notares \translate #(flip-coords 31 -1) \notami
   \translate #(flip-coords 26 -1) \notafa \translate #(flip-coords 21 -1) \notafas \translate #(flip-coords 16 -1) \notasol
   \translate #(flip-coords 11 -1) \notasols \translate #(flip-coords 6  -1) \notala \translate #(flip-coords 1  -1) \notalas
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| si 2 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    \translate #(flip-coords 86 2.8) \notado \translate #(flip-coords 81 2.8) \notados \translate #(flip-coords 76 2.8) \notare
    \translate #(flip-coords 71 2.8) \notares \translate #(flip-coords 66 2.8) \notami \translate #(flip-coords 61 2.8) \notafa
    \translate #(flip-coords 56 2.8) \notafas \translate #(flip-coords 51 2.8) \notasol \translate #(flip-coords 46 2.8) \notasols
    \translate #(flip-coords 41 2.8) \notala \translate #(flip-coords 36 2.8) \notalas \translate #(flip-coords 31 2.8) \notasi
    \translate #(flip-coords 26 2.8) \notado \translate #(flip-coords 21 2.8) \notados \translate #(flip-coords 16 2.8) \notare
    \translate #(flip-coords 11 2.8) \notares \translate #(flip-coords 6  2.8) \notami \translate #(flip-coords 1  2.8) \notafa
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| sol 3 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    \translate #(flip-coords 86 6.8) \notasols \translate #(flip-coords 81 6.8) \notala \translate #(flip-coords 76 6.8) \notalas
    \translate #(flip-coords 71 6.8) \notasi \translate #(flip-coords 66 6.8) \notado \translate #(flip-coords 61 6.8) \notados
    \translate #(flip-coords 56 6.8) \notare \translate #(flip-coords 51 6.8) \notares \translate #(flip-coords 46 6.8) \notami
    \translate #(flip-coords 41 6.8) \notafa \translate #(flip-coords 36 6.8) \notafas \translate #(flip-coords 31 6.8) \notasol
    \translate #(flip-coords 26 6.8) \notasols \translate #(flip-coords 21 6.8) \notala \translate #(flip-coords 16 6.8) \notalas
    \translate #(flip-coords 11 6.8) \notasi \translate #(flip-coords 6  6.8) \notado \translate #(flip-coords 1  6.8) \notados
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| ré 4 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    \translate #(flip-coords 86 10.8) \notares \translate #(flip-coords 81 10.8) \notami \translate #(flip-coords 76 10.8) \notafa
    \translate #(flip-coords 71 10.8) \notafas \translate #(flip-coords 66 10.8) \notasol \translate #(flip-coords 61 10.8) \notasols
    \translate #(flip-coords 56 10.8) \notala \translate #(flip-coords 51 10.8) \notalas \translate #(flip-coords 46 10.8) \notasi
    \translate #(flip-coords 41 10.8) \notado \translate #(flip-coords 36 10.8) \notados \translate #(flip-coords 31 10.8) \notare
    \translate #(flip-coords 26 10.8) \notares \translate #(flip-coords 21 10.8) \notami \translate #(flip-coords 16 10.8) \notafa
    \translate #(flip-coords 11 10.8) \notafas \translate #(flip-coords 6  10.8) \notasol \translate #(flip-coords 1  10.8) \notasols
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| la 5 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    \translate #(flip-coords 86 14.8) \notalas  \translate #(flip-coords 81 14.8)\notasi  \translate #(flip-coords 76 14.8) \notado
    \translate #(flip-coords 71 14.8) \notados  \translate #(flip-coords 66 14.8) \notare  \translate #(flip-coords 61 14.8) \notares
    \translate #(flip-coords 56 14.8) \notami  \translate #(flip-coords 51 14.8) \notafa  \translate #(flip-coords 46 14.8) \notafas
    \translate #(flip-coords 41 14.8) \notasol  \translate #(flip-coords 36 14.8) \notasols  \translate #(flip-coords 31 14.8) \notala
    \translate #(flip-coords 26 14.8) \notalas  \translate #(flip-coords 21 14.8) \notasi  \translate #(flip-coords 16 14.8) \notado
    \translate #(flip-coords 11 14.8) \notados  \translate #(flip-coords 6  14.8) \notare  \translate #(flip-coords 1  14.8) \notares
   %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%| mi 6 |%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    \translate #(flip-coords 86 18.8) \notafa  \translate #(flip-coords 81 18.8) \notafas  \translate #(flip-coords 76 18.8) \notasol
    \translate #(flip-coords 71 18.8) \notasols  \translate #(flip-coords 66 18.8) \notala  \translate #(flip-coords 61 18.8) \notalas
    \translate #(flip-coords 56 18.8) \notasi  \translate #(flip-coords 51 18.8) \notado  \translate #(flip-coords 46 18.8) \notados
    \translate #(flip-coords 41 18.8) \notare  \translate #(flip-coords 36 18.8) \notares  \translate #(flip-coords 31 18.8) \notami
    \translate #(flip-coords 26 18.8) \notafa  \translate #(flip-coords 21 18.8) \notafas  \translate #(flip-coords 16 18.8) \notasol
    \translate #(flip-coords 11 18.8) \notasols  \translate #(flip-coords 6  18.8) \notala  \translate #(flip-coords 1  18.8) \notalas
 % ==========================================================
 % ====================  FRETBOARD  =========================
 % ==========================================================
    %=== Marcações ===
  %  \path #0.3 #'((moveto 0 0) (lineto 90 0) (lineto 90 20) (lineto 0 20) (closepath))
  
    \translate #(flip-coords 76.8 9.8) \mark    \translate #(flip-coords 66.8 9.8) \mark
    \translate #(flip-coords 56.8 9.8) \mark    \translate #(flip-coords 46.8 9.8) \mark
    \translate #(flip-coords 31.8 5.8) \mark \translate #(flip-coords 31.8 13.8) \mark
    \translate #(flip-coords 16.8 9.8) \mark    \translate #(flip-coords 6.8 9.8) \mark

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
    
  }  }

% ==========================================================
% ====================  FIM FRET.  =========================
% ==========================================================
