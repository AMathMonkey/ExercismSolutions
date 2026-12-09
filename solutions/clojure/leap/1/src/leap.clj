(ns leap)

(defn divides? [dividend divisor]
  (zero? (rem dividend divisor)))

(defn leap-year? [year]
  (and 
   (divides? year 4)
   (or
    (not (divides? year 100))
    (divides? year 400))))
