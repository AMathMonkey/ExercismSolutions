(ns kindergarten-garden (:require [clojure.string :as str]))

(def ^:private plant-lookup {\V :violets \C :clover \G :grass \R :radishes})

(def ^:private default-students 
  ["Alice" "Bob" "Charlie" "David" "Eve" "Fred" "Ginny" "Harriet" "Ileana" "Joseph" "Kincaid" "Larry"])

(defn garden 
  ([plants students]
    (let [[r1 r2] (str/split plants #"\n")
          len (count r1)
          student-keywords (map #(keyword (str/lower-case %)) (sort students))]
      (into {} 
        (map 
         (fn [[s i]] [s (map plant-lookup (list (nth r1 i) (nth r1 (inc i)) (nth r2 i) (nth r2 (inc i))))])
         (map list student-keywords (range 0 len 2))))))
  ([plants] (garden plants default-students)))
