(defpackage :bottle-song
  (:use :common-lisp)
  (:export :recite))

(in-package :bottle-song)


(defun recite (start-bottles take-down)
  "Returns the song verses from START-BOTTLES down to (- START-BOTTLES TAKE-DOWN)."
  (loop for i from start-bottles above (- start-bottles take-down) 
   for first = t then nil
   nconc (unless first (list ""))
   nconc (verse i)))

(defun verse (n)
  (let ((line1 (format nil "~@(~r~) green bottle~:p hanging on the wall," n)))
    (list 
      line1 
      line1 
      "And if one green bottle should accidentally fall,"
      (format nil "There'll be ~[no~:;~:*~r~] green bottle~:p hanging on the wall." (1- n)))))
