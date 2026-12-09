(ns change)

(def ^:private helper 
  (memoize
    (fn [coins remaining]
      (cond
        (zero? remaining) '()
        (or (neg? remaining) (empty? coins)) false
        :else
          (let [[c & cs] coins
                path1 (helper coins (- remaining c))
                path2 (helper cs remaining)]
            (cond
              (and path1 path2) (min-key count (cons c path1) path2)
              path1 (cons c path1)
              path2 path2
              :else false))))))
  
(defn issue [target coin-set]
  (when (neg? target) (throw (new IllegalArgumentException "target can't be negative")))
  (or 
   (helper (sort < coin-set) target)
   (throw (new IllegalArgumentException "can't make target with given coins"))))
