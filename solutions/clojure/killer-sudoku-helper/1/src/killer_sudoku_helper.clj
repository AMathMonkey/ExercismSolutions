(ns killer-sudoku-helper)

(defn combinations
  "Returns the valid combinations for a given cage."
  [{sum :sum size :size exclude :exclude}]
  (letfn 
    [(all-combinations [coll n]
      (cond
        (zero? n) '(())
        (empty? coll) '()
        :else 
        (concat
          (map #(cons (first coll) %)
            (all-combinations (rest coll) (dec n)))
          (all-combinations (rest coll) n))))]
    (filter 
      #(= sum (reduce + %))
      (all-combinations
        (remove
          (set exclude)
          (range 1 10))
        size))))
