(ns grains)

(defn- pow 
  ([base exp] (pow base exp 1))
  ([base exp result] 
   (if-not (pos? exp) result
     (recur base (dec exp) (* result base)))))

(defn square [n]
  (pow (bigint 2) (dec n)))

(defn total []
  (transduce (map square) + (range 1 65)))
