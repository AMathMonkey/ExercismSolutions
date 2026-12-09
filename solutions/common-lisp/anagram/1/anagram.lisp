(defpackage :anagram
  (:use :cl)
  (:export :anagrams-for))

(in-package :anagram)

(defun get-sorted-string (string)
  (sort (copy-seq string) #'char-lessp))

(defun anagrams-for (subject candidates)
  "Returns a sublist of candidates which are anagrams of the subject."
  (let ((target (get-sorted-string subject)))
    (remove-if
      (lambda (word)
        (or 
          (equalp word subject)
          (not (equalp (get-sorted-string word) target))))
      candidates)))
