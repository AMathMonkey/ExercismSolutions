(ns octal)

(def ^:private octal-values (map-indexed vector "01234567"))

(defn- parse-digit [c]
  (ffirst (filter (fn [[i digit]] (= c digit)) octal-values)))

(defn to-decimal [oct-string]
  (reduce
   (fn [acc c]
     (let [digit (parse-digit c)]
       (if-not digit (reduced 0)
         (+ (* acc 8) digit))))
   0
   oct-string))