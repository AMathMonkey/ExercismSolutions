(ns raindrops)

(defn- evenly-divides [dividend divisor]
  (zero? (rem dividend divisor)))

(defn convert [num]
  (let [f3 (evenly-divides num 3)
        f5 (evenly-divides num 5)
        f7 (evenly-divides num 7)]
    (str 
     (when f3 "Pling")
     (when f5 "Plang")
     (when f7 "Plong")
     (when-not (or f3 f5 f7) num))))
