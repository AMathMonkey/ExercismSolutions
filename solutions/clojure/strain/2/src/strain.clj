(ns strain)

(defn retain [pred coll] 
  (mapcat #(when (pred %) (list %)) coll))

(defn discard [pred coll]
  (retain (complement pred) coll))
