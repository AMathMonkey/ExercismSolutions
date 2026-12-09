(ns acronym)

(defn acronym
  "Converts phrase to its acronym."
  [phrase]
  (as-> phrase v
    (map list v (conj (seq v) nil))
    (filter 
     (fn [[c prev]] 
       (cond
        (Character/isUpperCase c) (or (not prev) (not (Character/isUpperCase prev)))
        (Character/isLowerCase c) (and prev (not (Character/isLetter prev)))))
     v)
    (map first v)
    (map #(Character/toUpperCase %) v)
    (apply str v)))
