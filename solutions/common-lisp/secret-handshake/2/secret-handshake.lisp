(defpackage :secret-handshake
  (:use :cl)
  (:export :commands))

(in-package :secret-handshake)

(defun commands (number)
  (funcall (if (logbitp 4 number) #'nreverse #'identity)
    (append 
      (if (logbitp 0 number) '("wink") '())
      (if (logbitp 1 number) '("double blink") '())
      (if (logbitp 2 number) '("close your eyes") '())
      (if (logbitp 3 number) '("jump")))))
