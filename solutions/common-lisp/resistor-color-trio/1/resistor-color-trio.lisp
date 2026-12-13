(defpackage :resistor-color-trio
  (:use :cl)
  (:export :label))

(in-package :resistor-color-trio)

(defconstant +ordering+ '("black" "brown" "red" "orange" "yellow" "green" "blue" "violet" "grey" "white"))
(defconstant +prefixes+ '((9 . "giga") (6 . "mega") (3 . "kilo")))

(defun prefix (n)
  (or 
    (and (plusp n) 
      (let* ((m (log n 10))
             (matched (assoc-if (lambda (x) (>= m x)) +prefixes+)))
        (and matched (cons (cdr matched) (/ n (expt 10 (car matched)))))))
    (cons "" n)))

(defun label (colors)
  (destructuring-bind (tens ones zeroes) 
    (mapcar (lambda (s) (position s +ordering+ :test #'equal)) (subseq colors 0 3))
    (destructuring-bind (prefix . divided) 
      (prefix (* (+ (* 10 tens) ones) (expt 10 zeroes)))
      (format nil "~a ~aohm~2:*~P" divided prefix))))
