(ns change)

(def ^:private helper 
  (memoize
   (fn [coins remaining]
     (cond
       (zero? remaining) nil
       (or (neg? remaining) (empty? coins)) false
       :else
       (let [[c & rest] coins
             path1 (helper coins (- remaining c))
             path2 (helper rest remaining)]
         (cond
           (and (false? path1) (false? path2)) false
           (false? path1) path2
           (false? path2) (cons c path1)
           :else (min-key count (cons c path1) path2)))))))
  
(defn issue [target coin-set]
  (let [coins (sort < coin-set)
        result (helper coins target)]
    (if (false? result) 
      (throw (new IllegalArgumentException
                  (if (neg? target)
                    "target can't be negative"
                    "can't make target with given coins")))
      (if (nil? result) '() result))))
