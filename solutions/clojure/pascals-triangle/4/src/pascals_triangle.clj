(ns pascals-triangle)

(defn row [n]
  (if (<= n 1) [1]
    (reduce 
     (fn [prev i]
       (mapv 
        #(+' (if (= % 0) 0 (nth prev (dec %))) (if (= % (dec i)) 0 (nth prev %)))
        (range i)))
     [1] 
     (range 2 (inc n)))))

(def triangle (map row (range 1 ##Inf)))
