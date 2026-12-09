(defpackage :pig-latin
  (:use :cl)
  (:export :translate))

(in-package :pig-latin)

(defconstant +vowels+ 
  (vector "a" "e" "i" "o" "u"))

(defun starts-with-p (word prefix)
  (search prefix word :end2 (length prefix)))

(defun split (string)
  (with-input-from-string (in string)
    (loop for word = (read in nil)
     while word
     collect (string-downcase (string word)))))

(defun join (words)
  (with-output-to-string (s)
   (loop for (word . rest) on words
    do (princ word s)
    if rest do (princ " " s))))

(defun starts-with-vowel-p (word)
  (loop for v across #.(concatenate 'vector +vowels+ (list "xr" "yt"))
   thereis (starts-with-p word v)))

(defun consonant-cluster-length (word)
  (let ((first-vowel-pos 
          (loop for v across #.(concatenate 'vector +vowels+ (list "y"))
           if (search v word :start2 1) minimize it)))
    (if (string= "qu" (subseq word (1- first-vowel-pos) (1+ first-vowel-pos)))
      (1+ first-vowel-pos)
      first-vowel-pos)))

(defun translate-word (word)
  (if (starts-with-vowel-p word) (concatenate 'string word "ay")
    (let ((len (consonant-cluster-length word)))
      (concatenate 'string (subseq word len) (subseq word 0 len) "ay"))))

(defun translate (phrase)
  (join (mapcar #'translate-word (split phrase))))
