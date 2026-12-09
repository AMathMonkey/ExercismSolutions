(defmodule matching-brackets
  (export (paired? 1)))

(defun paired? (s)
  (fletrec
    ((check-stack (top stack rest)
       (andalso
         (/= stack '())
         (== (car stack) top)
         (loop (cdr stack) (cdr rest))))
     (loop (stack rest)
       (if (== rest '()) (== stack '())
         (case (car rest)
           (#\} (check-stack #\{ stack rest))
           (#\] (check-stack #\[ stack rest))
           (#\) (check-stack #\( stack rest))
           (x (when (or (== x #\() (== x #\[) (== x #\{)))
             (loop (cons x stack) (cdr rest)))
           (x (loop stack (cdr rest)))))))
    (loop '() s)))
