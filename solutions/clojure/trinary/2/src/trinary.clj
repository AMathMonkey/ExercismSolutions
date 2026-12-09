(ns trinary)

(def ^:private trinary-values (map-indexed vector "012"))

(defn- parse-digit [c]
  (ffirst (filter (fn [[i digit]] (= c digit)) trinary-values)))

(defn to-decimal [tri-string]
  (reduce
   (fn [acc c]
     (let [digit (parse-digit c)]
       (if-not digit (reduced 0)
         (+ (* acc 3) digit))))
   0
   tri-string))
