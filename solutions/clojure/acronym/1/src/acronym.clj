(ns acronym
  (:use [clojure.string :only (join upper-case)]))

(defn acronym
  "Converts phrase to its acronym."
  [phrase]
  (->> phrase
    (take-while #(not (= % \:)))
    join
    (re-seq #"\p{Lu}|\b\p{L}")
    join
    upper-case))
