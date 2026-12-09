(defpackage :word-count
  (:use :cl)
  (:export :count-words))
(in-package :word-count)

(defun count-words (sentence)
  (let ((counts (make-hash-table :test #'equal))
        (result (list)))
    (loop for c across sentence
     with current-word = ""
     if (or (char= c #\') (alphanumericp c))
     do (setf current-word (concatenate 'string current-word (string (char-downcase c))))
     else do (setf current-word (string-trim "'" current-word))
     and if (plusp (length current-word)) 
     do (progn 
          (incf (gethash current-word counts 0))
          (setf current-word ""))
     finally (progn (setf current-word (string-trim "'" current-word))
               (when (plusp (length current-word))
                 (incf (gethash current-word counts 0)))))
    (maphash (lambda (k v) (push (cons k v) result)) counts)
    result))
