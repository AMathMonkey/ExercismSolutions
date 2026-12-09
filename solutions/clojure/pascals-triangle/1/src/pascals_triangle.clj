(ns pascals-triangle)

(defn row [n]
  (if (<= n 1) [1]
    (loop [prev [1] 
           i 1]
      (if (= i n) prev
        (let [len (count prev)]
          (recur 
           (mapv #(cond 
                    (= % 0) (nth prev 0)
                    (= % len) (nth prev (dec len))
                    :else (+' (nth prev %) (nth prev (dec %)))) 
                 (range (inc len)))
           (inc i)))))))

(def triangle (map row (range 1 ##Inf)))
