(ns binary-search)

(defn middle [my-vector]
  (quot (dec (count my-vector)) 2))

(defn search-for [target my-seq]
  (let [my-vector (vec my-seq)]
    (loop [start 0
           end (count my-vector)]
      (when-not (< start end) (throw (new Exception "not found")))
      (let [my-subvec (subvec my-vector start end)
            mid-i-relative (middle my-subvec)
            item (my-subvec mid-i-relative)
            mid-i (+ start mid-i-relative)]
        (cond
          (= item target) mid-i
          (> item target) (recur start mid-i)
          :else (recur (inc mid-i) end))))))
