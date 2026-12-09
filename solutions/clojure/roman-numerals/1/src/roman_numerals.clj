(ns roman-numerals)

(defn numerals 
  ([n] (numerals n ""))
  ([n s]
   (condp <= n
     1000 (recur (- n 1000) (str s \M))
     900 (recur (- n 900) (str s "CM"))
     500 (recur (- n 500) (str s \D))
     400 (recur (- n 400) (str s "CD"))
     100 (recur (- n 100) (str s \C))
     90 (recur (- n 90) (str s "XC"))
     50 (recur (- n 50) (str s \L))
     40 (recur (- n 40) (str s "XL"))
     10 (recur (- n 10) (str s \X))
     9 (recur (- n 9) (str s "IX"))
     5 (recur (- n 5) (str s \V))
     4 (recur (- n 4) (str s "IV"))
     1 (recur (- n 1) (str s \I))
     s)))
