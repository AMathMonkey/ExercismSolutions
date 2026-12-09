(defpackage :rotational-cipher
  (:use :cl)
  (:export :rotate))

(in-package :rotational-cipher)

(defun rot-one-char (c key)
  (if (not (alpha-char-p c)) c
    (let* ((normalized (- (char-code (char-downcase c)) 97))
           (result-normalized (rem (+ key normalized) 26))
           (result (code-char (+ 97 result-normalized))))
      (funcall (if (upper-case-p c) #'char-upcase #'identity) result))))

(defun rotate (text key)
  (map 'string (lambda (c) (rot-one-char c key)) text))
