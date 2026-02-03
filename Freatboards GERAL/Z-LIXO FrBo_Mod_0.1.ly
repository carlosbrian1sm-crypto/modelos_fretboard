\version "2.24.4"

\paper { 
  top-margin = 20\mm
  bottom-margin = 20\mm
  left-margin = 20\mm
  right-margin = 20\mm
  oddHeaderMarkup = \markup { \hspace #35 { Cabeçalho da Página } }
  oddFooterMarkup = \markup { \hspace #35 { Rodapé da Página } }
}

  \markup {  %aqui funciona colocar o \vspace também.
    \column  { \vspace #1 
      \justify
        { \hspace #5 Lorem ipsum dolor sit amet, consectetur adipiscing elit. 
          Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. 
          Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. 
          Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur.
          %\null não funciona aqui para criar um enter, mas \vspace sim.         
          Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum. }
      \vspace #2  % <-- funciona porque está dentro do column
    }
 %aqui finaliza \markup
  }
%
%
%
%
#(define-markup-command (CasaI layout props x) (number?)
   (interpret-markup layout props
     (make-translate-markup (cons x -1)  ; corda 1 (mi agudo)
       (make-fontsize-markup 6 (make-simple-markup "o")))))

#(define-markup-command (CasaII layout props x) (number?)
   (interpret-markup layout props
     (make-translate-markup (cons x 2.8)  ; corda 2 (si)
       (make-fontsize-markup 6 (make-simple-markup "●")))))

#(define-markup-command (CasaIII layout props x) (number?)
   (interpret-markup layout props
     (make-translate-markup (cons x 6.8)  ; corda 3 (sol)
       (make-fontsize-markup 6 (make-simple-markup "●")))))

#(define-markup-command (CasaIV layout props x) (number?)
   (interpret-markup layout props
     (make-translate-markup (cons x 10.8) ; corda 4 (ré)
       (make-fontsize-markup 6 (make-simple-markup "●")))))

#(define-markup-command (CasaV layout props x) (number?)
   (interpret-markup layout props
     (make-translate-markup (cons x 14.8) ; corda 5 (lá)
       (make-fontsize-markup 6 (make-simple-markup "●")))))

#(define-markup-command (CasaVI layout props x) (number?)
   (interpret-markup layout props
     (make-translate-markup (cons x 18.8) ; corda 6 (mi grave)
       (make-fontsize-markup 6 (make-simple-markup "●")))))


% ================== USO: agora cada corda tem sua linha de chamadas ==================
\markup {
  \overlay {
    %===== QUADRO =====
    \path #0.3
      #'((moveto 0 0) (lineto 90 0) (lineto 90 20) (lineto 0 20) (closepath))

    %===== CORDAS =====
    \path #0.2 #'((moveto 0 0)  (lineto 90 0))   % corda 1 (y = 0)
    \path #0.2 #'((moveto 0 4)  (lineto 90 4))   % corda 2
    \path #0.2 #'((moveto 0 8)  (lineto 90 8))   % corda 3
    \path #0.2 #'((moveto 0 12) (lineto 90 12))  % corda 4
    \path #0.2 #'((moveto 0 16) (lineto 90 16))  % corda 5
    %\path #0.2 #'((moveto 0 20) (lineto 90 20)) % corda 6 (opcional visual)

    %===== NUT =====
    \path #0.8 #'((moveto 90 0.3) (lineto 90 19.7))

    %===== TRASTES =====
    \path #0.2 #'((moveto 85 0) (lineto 85 20))
    \path #0.2 #'((moveto 80 0) (lineto 80 20))
    \path #0.2 #'((moveto 75 0) (lineto 75 20))
    \path #0.2 #'((moveto 70 0) (lineto 70 20))
    \path #0.2 #'((moveto 65 0) (lineto 65 20))
    \path #0.2 #'((moveto 60 0) (lineto 60 20))
    \path #0.2 #'((moveto 55 0) (lineto 55 20))
    \path #0.2 #'((moveto 50 0) (lineto 50 20))
    \path #0.2 #'((moveto 45 0) (lineto 45 20))
    \path #0.2 #'((moveto 40 0) (lineto 40 20))
    \path #0.2 #'((moveto 35 0) (lineto 35 20))
    \path #0.2 #'((moveto 30 0) (lineto 30 20))
    \path #0.2 #'((moveto 25 0) (lineto 25 20))
    \path #0.2 #'((moveto 20 0) (lineto 20 20))
    \path #0.2 #'((moveto 15 0) (lineto 15 20))
    \path #0.2 #'((moveto 10 0) (lineto 10 20))
    \path #0.2 #'((moveto 5 0)  (lineto 5 20))

    %===== RÓTULOS =====
    \translate #'(92 . 19) "Mi"
    \translate #'(92 . 15) "La"
    \translate #'(92 . 11) "Ré"
    \translate #'(92 . 7)  "Sol"
    \translate #'(92 . 3)  "Si"
    \translate #'(92 . -1) "Mi"

    % ===== CASAS (por corda) =====
    % Linha por corda: repita os X que você já tem (se quiser que todas as cordas fiquem HORIZONTALMENTE alinhadas,
    % use os MESMOS Xs em cada linha abaixo — assim as bolinhas 2..6 seguirão a mesma posição horizontal que você
    % reajustou na corda 1).

    % --- Corda 1 (mi agudo) ---


    % --- corda 1 ---
    \CasaI #86 \CasaI #81 \CasaI #76 \CasaI #71 \CasaI #66 \CasaI #61
    \CasaI #56 \CasaI #51 \CasaI #46 \CasaI #41 \CasaI #36 \CasaI #31
    \CasaI #26 \CasaI #21 \CasaI #16 \CasaI #11 \CasaI #6  \CasaI #1

    % --- corda 2 ---
    \CasaII #86 \CasaII #81 \CasaII #76 \CasaII #71 \CasaII #66 \CasaII #61
    \CasaII #56 \CasaII #51 \CasaII #46 \CasaII #41 \CasaII #36 \CasaII #31
    \CasaII #26 \CasaII #21 \CasaII #16 \CasaII #11 \CasaII #6  \CasaII #1

    % --- corda 3 ---
    \CasaIII #86 \CasaIII #81 \CasaIII #76 \CasaIII #71 \CasaIII #66 \CasaIII #61
    \CasaIII #56 \CasaIII #51 \CasaIII #46 \CasaIII #41 \CasaIII #36 \CasaIII #31
    \CasaIII #26 \CasaIII #21 \CasaIII #16 \CasaIII #11 \CasaIII #6  \CasaIII #1

    % --- corda 4 ---
    \CasaIV #86 \CasaIV #81 \CasaIV #76 \CasaIV #71 \CasaIV #66 \CasaIV #61
    \CasaIV #56 \CasaIV #51 \CasaIV #46 \CasaIV #41 \CasaIV #36 \CasaIV #31
    \CasaIV #26 \CasaIV #21 \CasaIV #16 \CasaIV #11 \CasaIV #6  \CasaIV #1

    % --- corda 5 ---
    \CasaV #86 \CasaV #81 \CasaV #76 \CasaV #71 \CasaV #66 \CasaV #61
    \CasaV #56 \CasaV #51 \CasaV #46 \CasaV #41 \CasaV #36 \CasaV #31
    \CasaV #26 \CasaV #21 \CasaV #16 \CasaV #11 \CasaV #6  \CasaV #1

    % --- corda 6 ---
    \CasaVI #86 \CasaVI #81 \CasaVI #76 \CasaVI #71 \CasaVI #66 \CasaVI #61
    \CasaVI #56 \CasaVI #51 \CasaVI #46 \CasaVI #41 \CasaVI #36 \CasaVI #31
    \CasaVI #26 \CasaVI #21 \CasaVI #16 \CasaVI #11 \CasaVI #6  \CasaVI #1
  }
}
