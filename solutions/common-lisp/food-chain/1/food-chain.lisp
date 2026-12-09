(defpackage :food-chain
  (:use :cl)
  (:export :recite))

(in-package :food-chain)

(defun ending (verse)
  (if (= verse 8)
    "She's dead, of course!"
    "I don't know why she swallowed the fly. Perhaps she'll die."))

(defconstant +verse-info+
  (vector nil
    '("fly" nil)
    '("spider" "It wriggled and jiggled and tickled inside her." "spider that wriggled and jiggled and tickled inside her")
    '("bird" "How absurd to swallow a bird!")
    '("cat" "Imagine that, to swallow a cat!")
    '("dog" "What a hog, to swallow a dog!")
    '("goat" "Just opened her throat and swallowed a goat!")
    '("cow" "I don't know how she swallowed a cow!")
    '("horse" nil)))

(defun verse (verse)
  (with-output-to-string (s)
    (destructuring-bind (animal phrase) (subseq (svref +verse-info+ verse) 0 2)
      (format s "I know an old lady who swallowed a ~a.~%" animal)
      (when phrase (format s "~a~%" phrase))
      (when (<= 2 verse (- (length +verse-info+) 2))
        (loop for i from verse downto 2
         for (animal) = (svref +verse-info+ i)
         for (next nil alt-next) = (svref +verse-info+ (1- i))
         do (format s "She swallowed the ~a to catch the ~a.~%" animal (or alt-next next))))
      (princ (ending verse) s))))

(defun recite (start-verse end-verse)
  (with-output-to-string (s)
    (loop for verse from start-verse to end-verse
     do (princ (verse verse) s)
     unless (= verse end-verse) do (format s "~%~%"))))
