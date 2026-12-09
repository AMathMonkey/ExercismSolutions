(ns grade-school)

(defn grade [school grade]
  (school grade []))

(defn add [school name grade]
  (update (or school (sorted-map)) grade #(conj (or % []) name)))

(defn sorted [school] 
  (into (sorted-map) (for [[grade names] school] [grade (sort names)])))
