(defpackage :atbash-cipher
  (:use :cl)
  (:export :encode))

(in-package :atbash-cipher)

(defun normalize (str)
  (coerce 
    (reduce 
      (lambda (c result) (if (alphanumericp c) (cons (char-downcase c) result) result))
      str 
      :initial-value (list) :from-end t)
    'string))

(defun encode-char (c)
  (if (digit-char-p c) c
    (code-char (+ 97 (- 25 (- (char-code c) 97))))))

(defun encode (plaintext)
  (coerce
    (loop for c across (normalize plaintext)
     for i from 0
     if (= i 5) collect #\Space and do (setq i 0)
     collect (encode-char c))
    'string))
