(ns collatz-conjecture)

(defn collatz [num]
  (when (< num 1) (throw (IllegalArgumentException. num)))
  (loop [steps 0 n num]
    (if (= n 1) steps
      (recur (inc steps) (if (even? n) (/ n 2) (inc (* 3 n)))))))
