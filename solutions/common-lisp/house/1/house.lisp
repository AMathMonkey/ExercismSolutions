(defpackage :house
  (:use :cl)
  (:export :recite))

(in-package :house)

(defconstant +nouns+
  (vector 
    "house" "malt" "rat" "cat" "dog" "cow with the crumpled horn" 
    "maiden all forlorn" "man all tattered and torn" "priest all shaven and shorn"
    "rooster that crowed in the morn" "farmer sowing his corn" "horse and the hound and the horn"))

(defconstant +verbs+
  (vector 
    "lay in" "ate" "killed" "worried" "tossed" "milked"
    "kissed" "married" "woke" "kept" "belonged to"))

(defun recite (start-verse end-verse)
  (with-output-to-string (s)
    (loop for i from start-verse to end-verse
     do (format s "~&~a" (verse i)))))
  
(defun verse (n)
  (if (= n 1) "This is the house that Jack built."
    (with-output-to-string (s)
      (format s "This is the ~a " (elt +nouns+ (1- n)))
      (loop for i from (- n 2) downto 0
       do (format s "that ~a the ~a " (elt +verbs+ i) (elt +nouns+ i)))
      (format s "that Jack built."))))
