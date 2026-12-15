(ns say
  (:require [clojure.string :as str]))

(defn- parse-digit [n]
  (nth [nil "one" "two" "three" "four" "five" "six" "seven" "eight" "nine"] n))

(defn parse-tens [n]
  (nth [nil nil "twenty" "thirty" "forty" "fifty" "sixty" "seventy" "eighty" "ninety"] n))

(defn- parse-99 [n]
  (case n
    10 "ten"
    11 "eleven"
    12 "twelve"
    13 "thirteen"
    14 "fourteen"
    15 "fifteen"
    16 "sixteen"
    17 "seventeen"
    18 "eighteen"
    19 "nineteen"
    (if (< n 10) 
      (parse-digit n) 
      (str 
        (parse-tens (quot n 10)) 
        (when-not (zero? (mod n 10)) 
          (str "-" (parse-digit (mod n 10))))))))

(defn- parse-999 [n]
  (str/join " "
    (keep identity 
      [(when (>= n 100) 
        (str (parse-digit (quot n 100)) " hundred"))
       (parse-99 (mod n 100))])))

(defn number [num]
  (cond 
    (zero? num) "zero"
    (or (neg? num) (>= num 1e12)) (throw (IllegalArgumentException. "Input out of range"))
    :else (str/join " "
      (keep identity 
        [(when (>= num 1e9) 
           (str (parse-999 (quot num (long 1e9))) " billion"))
         (when (>= (mod num (long 1e9)) 1e6) 
           (str (parse-999 (quot (mod num (long 1e9)) (long 1e6))) " million"))
         (when (>= (mod num (long 1e6)) 1000) 
           (str (parse-999 (quot (mod num (long 1e6)) 1000)) " thousand"))
         (when (pos? (mod num 1000)) 
           (parse-999 (mod num 1000)))]))))
