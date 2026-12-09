(ns trinary)

(def ^:private trinary-values (map-indexed vector "012"))

(defn- parse-digit [c]
  (ffirst (filter (fn [[i digit]] (= c digit)) trinary-values)))

(defn to-decimal [tri-string]
  (first
   (reduce
    (fn [[sum place-val] c]
      (let [digit (parse-digit c)]
        (if-not digit (reduced [0])
          [(+ sum (* place-val digit)) (* place-val 3)])))
    [0 1]
    (reverse tri-string))))
