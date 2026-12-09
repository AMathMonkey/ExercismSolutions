(ns strain)

(defn retain 
  ([pred coll] (retain pred coll []))
  ([pred [f & r] result] 
     (if (not f) result
       (recur pred r (if (pred f) (conj result f) result)))))

(defn discard [pred coll]
  (retain (complement pred) coll))
