(defpackage :book-store
  (:use :cl)
  (:export :calculate-price))

(in-package :book-store)

(defun group-cost (size)
  (* size 800 (svref #.(vector nil 1 95/100 90/100 80/100 75/100) size)))

(defun remove-books (counts)
  (loop for k being the hash-key of counts do (decf (gethash k counts))
   if (zerop (gethash k counts)) do (remhash k counts)))

(defun count-books (basket)
  (loop with counts = (make-hash-table)
   for book in basket do (incf (gethash book counts 0))
   finally (return counts)))

(defun five-three-to-four-four (group-sizes)
  (nsubstitute 4 3 (nsubstitute 4 5 group-sizes :count 1) :count 1))

(defun calculate-price (basket)    
  (let* ((counts (count-books basket))
         (group-sizes 
           (loop for count = (hash-table-count counts)
            while (plusp count)
            collect count 
            do (remove-books counts))))
    (loop while (and (member 5 group-sizes) (member 3 group-sizes))
     do (setq group-sizes (five-three-to-four-four group-sizes))
     finally (return (reduce #'+ group-sizes :key #'group-cost)))))
