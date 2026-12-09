(ns isbn-verifier)

(defn isbn? [isbn] 
  (let [filtered (filterv #(Character/isLetterOrDigit %) isbn)]
    (and (= (count filtered) 10)
      (let [sum (reduce 
                 (fn [sum [i c]]
                   (cond 
                     (and (= i 9) (= c \X)) (+ sum 10)
                     (Character/isDigit c) (+ sum (* (- 10 i) (Character/digit c 10)))
                     :else (reduced false)))
                 0
                 (map-indexed vector filtered))]
        (and sum (zero? (mod sum 11)))))))
