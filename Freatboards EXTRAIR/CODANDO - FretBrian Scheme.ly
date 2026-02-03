\version "2.24.4"

#(define xxx (markup
     #:halign -1 #:raise 0.2 #:bold #:fontsize 3
     #:with-color (rgb-color 0.6 0.6 0.6)
     #:override '(font-name . "Arial Black") " X"))

#(define xxo (markup 
     #:halign -1 #:raise 0.2 #:bold #:fontsize 3
                                             "𒊹"))
% =============================================== COORDENADAS CORDA-CASA
#(define x-map '(0 6 11 16 21 26))
#(define y-map '(-1 2.8 6.8 10.8 14.8 18.8))
% -----------------------------------------------X lógico → X real | X começa em 0
#(define (grid->x x)
   (if (and (integer? x)
            (<= 0 x (- (length x-map) 1)))
       (list-ref x-map x)
       (ly:error "X lógico inválido: ~a" x)))
% ---------------------------------------------- Y lógico → Y real (invertido) | Y começa em 1
#(define (grid->y y)
   (if (and (integer? y)
            (<= 1 y (length y-map)))
       (list-ref y-map (- (length y-map) y))
       (ly:error "Y lógico inválido: ~a" y)))
% ---------------------------------------------- aPLICANDO E INVERTENDO X Y
#(define (dedo y x)
   (cons
     (grid->x x)
     (grid->y y)))
% ---------------------------------------------------------------------------------------------

%---------------------------------------------------- Dedo
#(define (mk-dedo y x simbolo)
   (markup
     #:translate (dedo y x)
     simbolo))
%---------------------------------------------------- Dedos
#(define (mk-dedos lista simbolo)
   (map (lambda (par)
   (markup  #:translate (dedo (car par) (cdr par))  simbolo)) lista))

%--------------------------------------------------- Posição das casas
#(define (mk-posicao-casa texto x)
   (markup #:with-color (rgb-color 0.5 0.5 0.5)
     #:translate (cons x -4) #:bold texto))
%--------------------------------------------------- Nome dos acordes
#(define (mk-nome-acorde nome sufixo)
  (markup #:with-color (rgb-color 0 0 0)
    #:translate '(16 . 26) #:halign 0 #:fontsize 6 #:bold
    #:concat ((markup nome) (markup #:fontsize -3 #:raise 1 sufixo))))


%--------------------------------------------------- fretboard+
#(define (mk-explicacao texto)
   (markup
     #:with-color (rgb-color 0.6 0.6 0.6)
     #:translate '(16 . 22)
     #:halign 0
     #:fontsize 2
     texto))
#(define (fretpos
  dedos abertos casa-texto casa-x  nome sufixo  explicacao)
 (make-overlay-markup
 (append (list fretBrian) (mk-dedos dedos xxo) (mk-dedos abertos xxx)
 (list (mk-posicao-casa casa-texto casa-x) (mk-nome-acorde nome sufixo) (mk-explicacao explicacao)))))

%--------------------------------------------------- fretBrian
#(define fretBrian
   (markup
     #:overlay
     (#:path 0.2 '((moveto 5 0)  (lineto 31 0))
      #:path 0.2 '((moveto 5 4)  (lineto 31 4))
      #:path 0.2 '((moveto 5 8)  (lineto 31 8))
      #:path 0.2 '((moveto 5 12) (lineto 31 12))
      #:path 0.2 '((moveto 5 16) (lineto 31 16))
      #:path 0.2 '((moveto 5 20) (lineto 31 20))

      #:path 0.8 '((moveto 4.8 0.3) (lineto 4.8 19.7))

      #:path 0.2 '((moveto 10 0) (lineto 10 20))
      #:path 0.2 '((moveto 15 0) (lineto 15 20))
      #:path 0.2 '((moveto 20 0) (lineto 20 20))
      #:path 0.2 '((moveto 25 0) (lineto 25 20))
      #:path 0.2 '((moveto 30 0) (lineto 30 20))
      
#:translate '(16.8 . 9.8) #:fontsize 6 #:override '(font-name . "bookman old style") "."
#:translate '(26.8 . 9.8) #:fontsize 6 #:override '(font-name . "bookman old style") "." 
        

#:path 0.1 '((moveto 0 -4.5) (lineto 32 -4.5) (lineto 32 31) (lineto 0 31) (closepath))
#:path 0.1 '((moveto -0.5 -5) (lineto 32.5 -5) (lineto 32.5 31.5) (lineto -0.5 31.5) (closepath)))))

\markup {
  #(fretpos
     '((1 . 5) (2 . 4) (3 . 3) (4 . 2) (5 . 1)) ; dedos
     '((6 . 0))                               ; cordas soltas / mutadas
     "[2ª]" 10.7                              ; posição da casa
     "C" "sus4"                               ; nome + sufixo
     "Fôrma de Dó")                           % explicação
}
