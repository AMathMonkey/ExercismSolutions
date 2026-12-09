(ns binary)

(defn to-decimal [bin-str]
  (reduce + 
    (map (fn [bit i] (if (= bit \1) (bit-shift-left 1 i) 0))
      (reverse bin-str) (range))))
