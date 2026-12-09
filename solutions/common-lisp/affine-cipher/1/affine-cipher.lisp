(defpackage :affine-cipher
  (:use :cl)
  (:export :encode :decode))

(in-package :affine-cipher)

(defconstant +m+ 26)

(defun normalize (string)
  (string-downcase (remove-if #.(complement #'alphanumericp) string)))

(defun encoded-charlist-to-string (charlist)
  (with-output-to-string (*standard-output*)
    (loop for (c . rest) on charlist
     for i = 0 then (rem (+ i 1) 5)
     do (princ c)
     if (and rest (= i 4)) do (princ #\Space))))

(defun validate (a)
  (= 1 (gcd a +m+)))

(defun encode-char (char a b)
  (if (digit-char-p char) char
    (let* ((i (- (char-code char) 97))
           (encoded (rem (+ (* a i) b) +m+)))
      (code-char (+ encoded 97)))))

(defun encode (plaintext a b)
  (when (validate a)
    (encoded-charlist-to-string 
      (map 'list (lambda (c) (encode-char c a b)) (normalize plaintext)))))

(defun mmi (a)
  (loop for i from 0 below +m+
   if (= 1 (mod (* i a) +m+))
   return i))

(defun decode-char (char a b)
  (if (digit-char-p char) char
    (let* ((y (- (char-code char) 97))
           (decoded (mod (* (mmi a) (- y b)) +m+)))
      (code-char (+ decoded 97)))))

(defun decode (ciphertext a b)
  (when (validate a)
    (map 'string (lambda (c) (decode-char c a b)) (normalize ciphertext))))
