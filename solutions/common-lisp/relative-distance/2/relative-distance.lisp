(defpackage :relative-distance
  (:use :cl)
  (:export :degree-of-separation))

(in-package :relative-distance)

(defun degree-1-relationships (family-tree)
  (flet ((get-nested-hash (key hash) 
           (or (gethash key hash)
             (setf (gethash key hash) (make-hash-table :test #'equal)))))
    (loop with res = (make-hash-table :test #'equal)
     for (parent . children) in family-tree
     for family = (cons parent children)
     do (loop for (p1 . rest) on family
         for p1hash = (get-nested-hash p1 res)
         do (loop for p2 in rest
             for p2hash = (get-nested-hash p2 res)
             do (setf (gethash p2 p1hash) 1 (gethash p1 p2hash) 1)))
    finally (return res))))

(defun relationships (family-tree)
  (flet ((copy-hash-table (hash)
           (loop with res = (make-hash-table :test (hash-table-test hash))
            for k being the hash-keys of hash using (hash-value v)
            do (setf (gethash k res) v)
            finally (return res))))
    (loop with res = (degree-1-relationships family-tree)
     with changed = t
     until (not changed)
     do (setf changed nil)
     do (loop for p1 being the hash-keys of res using (hash-value p1-rel)
         for p1-rel-copy = (copy-hash-table p1-rel)
         do (loop for p2 being the hash-keys of p1-rel using (hash-value p2-dist)
             do (loop for p3 being the hash-keys of (gethash p2 res) using (hash-value p3-dist)
                 for p3-dist1 = (+ p2-dist p3-dist)
                 when (and (not (equal p1 p3)) (< p3-dist1 (gethash p3 p1-rel (1+ p3-dist1))))
                 do (setf (gethash p3 p1-rel-copy) p3-dist1 changed t)))
         do (setf (gethash p1 res) p1-rel-copy))
     finally (return res))))

(defun degree-of-separation (family-tree person-a person-b)
  (let ((res (relationships family-tree)))
    (gethash person-b (gethash person-a res))))
