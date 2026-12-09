(defpackage :robot-name
  (:use :cl)
  (:export :build-robot :robot-name :reset-name))

(in-package :robot-name)

(defvar *existing-names* (make-hash-table :test #'equal))

(defun rand-letter ()
  (code-char (+ 65 (random #.(1+ (- 90 65))))))

(defun rand-digit-char ()
  (digit-char (random 10)))

(defun name-unique-p (name)
  (when (not (nth-value 1 (gethash name *existing-names*)))
    name))

(defun new-name ()
  (coerce
    (loop for new-name = 
       (loop for i from 1 to 5
        if (<= 1 i 2) collect (rand-letter)
        else collect (rand-digit-char))
     if (name-unique-p new-name) return it)
    'string))

(defun build-robot ()
  (list (new-name)))

(defun robot-name (robot)
  (car robot))

(defun reset-name (robot)
  (rplaca robot (new-name))
  (remhash (car robot) *existing-names*))
