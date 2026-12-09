(defpackage :matrix
  (:use :cl)
  (:export :row :column))

(in-package :matrix)

(defun parse (input-matrix)
  (loop with curr-num = ""
   with cols
   with result
   for c across input-matrix
   if (digit-char-p c) do (setq curr-num (concatenate 'string curr-num (string c)))
   else do (push (parse-integer curr-num) result) and do (setq curr-num "")
   if (and (not cols) (char= #\Newline c)) do (setq cols (length result))
   finally (when (plusp (length curr-num)) (push (parse-integer curr-num) result))
   finally (when (not cols) (setq cols (length result)))
   finally (return (values cols (coerce (reverse result) 'vector)))))

(defun row (input-matrix index)
  (multiple-value-bind (cols nums) (parse input-matrix)
    (loop with rows = (/ (length nums) cols)
     with start = (* cols (1- rows))
     for i from start below (+ start cols)
     collect (svref nums i))))

(defun column (input-matrix index)
  (multiple-value-bind (cols nums) (parse input-matrix)
    (loop with start = (1- index)
     for i from start below (length nums) by cols
     collect (svref nums i))))
