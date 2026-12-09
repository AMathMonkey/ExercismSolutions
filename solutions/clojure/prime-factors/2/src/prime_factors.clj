(ns prime-factors)

(defn of [n]
  (loop [n n
         i 2
         result (vector)]
    (cond 
      (< n i) result
      (zero? (mod n i)) (recur (/ n i) i (conj result i))
      :else (recur n (inc i) result))))
