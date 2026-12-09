(defpackage :diamond
  (:use :cl)
  (:export :rows))

(in-package :diamond)

(defun row (num half-col-width)
  (let ((half-row
          (with-output-to-string (*standard-output*)
            (loop for i from half-col-width downto 1
             do (princ (if (= i num) (code-char (+ num 64)) #\Space))))))
    (with-output-to-string (*standard-output*)
      (princ half-row)
      (when (> half-col-width 1) (princ (subseq (nreverse half-row) 1))))))

(defun rows (letter)
  (let* ((half-col-width (- (char-code letter) 64))
         (half-result (loop for i from 1 to half-col-width collect (row i half-col-width))))
    (nconc 
       half-result 
       (when (> half-col-width 1) (subseq (reverse half-result) 1)))))
