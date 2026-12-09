(ns grade-school)

(defn grade [school grade]
  (vec (school grade)))

(defn add [school name grade]
  (update (or school (sorted-map)) grade #(conj (vec %) name)))

(defn sorted [school] 
  (into (sorted-map) (for [[grade names] school] [grade (sort names)])))
