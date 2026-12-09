(ns pascals-triangle)

(defn row [n]
  (if (<= n 1) [1]
    (reduce 
     (fn [prev i]
       (mapv 
        #(cond 
           (= % 0) (nth prev 0)
           (= % (dec i)) (nth prev (- i 2))
           :else (+' (nth prev %) (nth prev (dec %)))) 
        (range i)))
     [1] 
     (range 2 (inc n)))))

(def triangle (map row (range 1 ##Inf)))
