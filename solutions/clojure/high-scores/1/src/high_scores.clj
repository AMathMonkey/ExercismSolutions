(ns high-scores)

(def scores
  "Returns all scores"
  identity)

(def latest
  "Returns the latest score"
  last)

(def personal-best
  "Returns the top (highest) score"
  (partial reduce max))

(def personal-top-three
  "Returns the top three scores"
  (comp (partial take 3) (partial sort >)))
