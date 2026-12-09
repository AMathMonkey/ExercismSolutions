(defpackage :lucys-magnificent-mapper
  (:use :cl)
  (:export :make-magnificent-maybe :only-the-best))

(in-package :lucys-magnificent-mapper)

(defun make-magnificent-maybe (function list)
  (mapcar function list))

(defun only-the-best (function list)
  (remove-if (lambda (elem) (or (funcall function elem) (= 1 elem))) list))
