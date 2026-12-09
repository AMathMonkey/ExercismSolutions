(ns octal)

(def ^:private octal-values (map-indexed vector "01234567"))

(defn- parse-digit [c]
  (ffirst (filter (fn [[i digit]] (= c digit)) octal-values)))

(defn to-decimal [oct-string]
  (first
   (reduce
    (fn [[sum place-val] c]
      (let [digit (parse-digit c)]
        (if-not digit (reduced [0])
          [(+ sum (* place-val digit)) (* place-val 8)])))
    [0 1]
    (reverse oct-string))))