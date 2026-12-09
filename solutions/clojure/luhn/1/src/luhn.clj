(ns luhn)

(defn- divisible-by-10? [n]
  (zero? (rem n 10)))

(defn- calc-luhn-sum [digits]
  (first 
   (reduce 
    (fn [[sum even] d] 
      [(+ sum 
          (if even
            (let [doubled (* d 2)] 
              (if (> doubled 9) 
                (- doubled 9)
                doubled))
            d))
       (not even)])
    [0 false]
    (reverse digits))))

(defn valid? [s]
  (and (every? #(or (Character/isDigit %) (Character/isWhitespace %)) s)
    (let [digits (vec (keep #(when (Character/isDigit %) (Character/digit % 10)) s))]
      (and (> (count digits) 1) (divisible-by-10? (calc-luhn-sum digits))))))
