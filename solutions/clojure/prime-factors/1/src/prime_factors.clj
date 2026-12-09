(ns prime-factors)

(defn of [n]
  (loop [n1 n factors (vector)]
    (let [fac (first (filter #(zero? (rem n1 %)) (range 2 (inc n1))))]
      (if-not fac factors
        (recur (/ n1 fac) (conj factors fac))))))
