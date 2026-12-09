(defpackage :yacht
  (:use :cl)
  (:export :score))
(in-package :yacht)

(defun score (scores category)
  "Returns the score of the dice for the given category."
  (case category
    (:ones (sum-count scores 1))
    (:twos (sum-count scores 2))
    (:threes (sum-count scores 3))
    (:fours (sum-count scores 4))
    (:fives (sum-count scores 5))
    (:sixes (sum-count scores 6))
    (:full-house (full-house scores))
    (:four-of-a-kind (four-of-a-kind scores))
    (:little-straight (if (equal (sort scores #'<) (list 1 2 3 4 5)) 30 0))
    (:big-straight (if (equal (sort scores #'<) (list 2 3 4 5 6)) 30 0))
    (:choice (loop for d in scores sum d))
    (:yacht (if (= 1 (hash-table-count (counts scores))) 50 0))))

(defun sum-count (scores number)
  (loop for s in scores when (= s number) sum s))

(defun full-house (scores)
  (let ((hash (counts scores)))
    (if (and (= 2 (hash-table-count hash)) 
         (loop for v being each hash-value in hash
          return (find v (list 2 3))))
      (loop for d in scores sum d)
      0)))

(defun four-of-a-kind (scores)
  (let ((hash (counts scores)))
    (if (<= (hash-table-count hash) 2)
      (loop for k being each hash-key in hash using (hash-value v)
       when (>= v 4) sum (* k 4))
      0)))

(defun counts (scores)
  (loop with result = (make-hash-table)
   for d in scores
   do (incf (gethash d result 0))
   finally (return result)))
