(defmodule resistor-color
    (export (color-code 1)
            (colors 0)))

(defun colors ()
  '("black" "brown" "red" "orange" "yellow" "green" "blue" "violet" "grey" "white"))

(defun color-code (s)
  (letrec-function ((loop (lambda (i rest) 
                     (if (== s (car rest)) i 
                       (loop (+ 1 i) (cdr rest))))))
    (loop 0 (colors))))
