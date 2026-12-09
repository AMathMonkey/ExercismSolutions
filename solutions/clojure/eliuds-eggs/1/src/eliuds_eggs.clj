(ns eliuds-eggs)

(defn egg-count [number]
  (if-not (pos? number) 0
    (+ (bit-and number 1) (egg-count (bit-shift-right number 1)))))
