(ns hexadecimal)

(def ^:private valid-chars [\0 \1 \2 \3 \4 \5 \6 \7 \8 \9 \a \b \c \d \e \f])

(defn- convert-digit [char]
  (ffirst 
   (filter 
    (fn [[_ c]] (= c char)) 
    (map-indexed vector valid-chars))))

(defn hex-to-int [hex]
  (as-> hex v
    (reverse v)
    (reduce 
     (fn [[total place-value] c] 
       (if-let [d (convert-digit c)]
         [(+ total (* place-value d)) (* place-value 16)]
         (reduced [0])))
     [0 1]
     v)
    (first v)))
