(ns hamming)

(defn distance [strand1 strand2]
  (when (apply = (map count (list strand1 strand2)))
    (->> (map = strand1 strand2)
      (filter false?)
      count)))
