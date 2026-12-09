(defpackage :isbn-verifier
  (:use :cl)
  (:export :validp))

(in-package :isbn-verifier)

(defun check-digit-p (digit)
  (or (digit-char-p digit) (when (char= digit #\X) 10)))

(defun validp (isbn)
  (let* ((normalized (remove-if (complement #'alphanumericp) isbn))
         (len (length normalized)))
    (when (= len 10)
      (loop for i from 10 downto 1
       for c = (char normalized (- len i))
       for v = (funcall (if (= i 1) #'check-digit-p #'digit-char-p) c)
       always v
       sum (* i v) into total
       finally (return (zerop (rem total 11)))))))
