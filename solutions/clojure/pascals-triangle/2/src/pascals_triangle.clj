(ns pascals-triangle)

(defn row [n]
  (if (<= n 1) [1]
    (reduce 
     (fn [prev i]
       (let [len (count prev)]
         (mapv 
          #(cond 
             (= % 0) (nth prev 0)
             (= % len) (nth prev (dec len))
             :else (+' (nth prev %) (nth prev (dec %)))) 
          (range (inc len)))))
     [1] 
     (range 2 (inc n)))))

(def triangle (map row (range 1 ##Inf)))
