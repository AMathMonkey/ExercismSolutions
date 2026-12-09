(defpackage :two-bucket
  (:use :cl)
  (:export :measure))

(in-package :two-bucket)

(defun opposite-bucket (bucket)
  (ecase bucket
    (:one :two)
    (:two :one)))

(defun ensure-absent-and-add (set item)
  (unless (nth-value 1 (gethash item set))
    (setf (gethash item set) nil)
    t))

(defun result (moves goal-bucket other-bucket)
  (list (cons :moves moves) (cons :goal-bucket goal-bucket) (cons :other-bucket other-bucket)))

(defun measure (bucket-one bucket-two goal start-bucket)
  "Function to solve the two-bucket puzzle, if possible, when given the capacities
of both buckets, a goal, and which bucket to start with.  Returns an alist of moves
required to reach the goal, the name of the bucket that reached the goal, and the
amount of water left over in the other bucket."
  (loop with (start-capacity other-capacity) = (if (eql start-bucket :one) 
                                                 (list bucket-one bucket-two)
                                                 (list bucket-two bucket-one))
   with start = 0 with other = 0
   with cycles = (make-hash-table :test #'equal)
   initially (cond
               ((zerop goal) (return (result 0 start-bucket 0)))
               ((= other-capacity goal) (return (result 2 (opposite-bucket start-bucket) start-capacity))))
   for action from 0
   for cycle = (cons start other)
   if (= goal start) return (result action start-bucket other)
   else if (= goal other) return (result action (opposite-bucket start-bucket) start)
   always (ensure-absent-and-add cycles cycle)
   if (zerop start) do (setq start start-capacity)
   else if (= other other-capacity) do (setq other 0)
   else do (let ((to-pour (min start (- other-capacity other))))
             (incf other to-pour)
             (decf start to-pour))))
  