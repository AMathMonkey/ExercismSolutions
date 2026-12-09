(defpackage :phone-number
  (:use :cl)
  (:export :clean))

(in-package :phone-number)

(defconstant +invalid-result+ "0000000000")

(defun clean (phrase)
  "Converts a PHRASE string into a string of digits.
Will evaluate to \"0000000000\" in case of an invalid input."
  (flet ((validate1 (phrase)
           "Takes a phone number and ensures that it is 10 or 11 digits long, returning the 10 relevant digits"
           (let ((len (length phrase)))
             (cond
               ((= 10 len) phrase)
               ((and (= 11 len) (char= #\1 (char phrase 0))) (subseq phrase 1))
               (t +invalid-result+))))
         (validate2 (phrase)
           "Takes a phone number and ensures that digits 0 and 3 are greater than 1"
           (if (every (lambda (i) (< 1 (digit-char-p (char phrase i)))) (list 0 3))
             phrase +invalid-result+)))
    (validate2 (validate1 (remove-if (complement #'digit-char-p) phrase)))))
