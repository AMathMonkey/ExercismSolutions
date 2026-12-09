(defpackage :crypto-square
  (:use :cl)
  (:export :encipher))
(in-package :crypto-square)



(defun normalize (text)
  (reduce 
    (lambda (acc c) (concatenate 'string acc (when (alphanumericp c) (string-downcase c))))
    text :initial-value ""))

(defun encipher (plaintext)
  (let* ((normalized (normalize plaintext))
         (len (length normalized))
         (sqrt (sqrt len))
         (rows (round sqrt))
         (cols (ceiling sqrt)))
    (with-output-to-string (s)
      (loop for col from 0 to (1- cols)
       do (loop for row from 0 to (1- rows)
           for index = (+ col (* row cols))
           do (princ (if (< index len) (char normalized index) #\Space) s))
       unless (= col (1- cols)) do (princ #\Space s)))))
