(ns flatten-array)

(defn flatten [structure] 
  (if (number? structure) (list structure)
    (mapcat flatten structure)))