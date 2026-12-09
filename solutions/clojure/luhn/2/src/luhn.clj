(ns luhn)

(defn- calc-luhn-sum [digits]
  (reduce 
   (fn [sum [i d]] 
     (+ sum 
      (if-not (zero? (rem i 2))
        (let [doubled (* d 2)]
          (if (> doubled 9)
            (- doubled 9)
            doubled))
        d)))
   0
   (map-indexed vector (reverse digits))))

(defn valid? [s]
  (and (every? #(or (Character/isDigit %) (Character/isWhitespace %)) s)
    (let [digits (vec (keep #(when (Character/isDigit %) (Character/digit % 10)) s))]
      (and (> (count digits) 1) (zero? (rem (calc-luhn-sum digits) 10))))))
