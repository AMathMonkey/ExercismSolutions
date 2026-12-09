(defpackage :secret-handshake
  (:use :cl)
  (:export :commands))

(in-package :secret-handshake)

(defun commands (number)
  (let ((result (list)))
    (when (logbitp 0 number) (push "wink" result))
    (when (logbitp 1 number) (push "double blink" result))
    (when (logbitp 2 number) (push "close your eyes" result))
    (when (logbitp 3 number) (push "jump" result))
    (if (logbitp 4 number) result (nreverse result))))
