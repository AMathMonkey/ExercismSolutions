(ns say
  (:require [clojure.string :as str]))

(defn- format-digit [n]
  (nth [nil "one" "two" "three" "four" "five" "six" "seven" "eight" "nine"] n))

(defn format-tens [n]
  (nth [nil nil "twenty" "thirty" "forty" "fifty" "sixty" "seventy" "eighty" "ninety"] n))

(defn- format-99 [n]
  (condp == n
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
      (format-digit n)
      (str
        (format-tens (quot n 10))
        (let [mod10 (mod n 10)]
          (when-not (zero? mod10)
          (str "-" (format-digit mod10))))))))

(defn- format-999 [n]
  (str/join " "
    (remove nil?
      [(when (>= n 100)
        (str (format-digit (quot n 100)) " hundred"))
       (format-99 (mod n 100))])))

(defn number [num]
  (cond
    (zero? num) "zero"
    (or (neg? num) (>= num 1e12)) (throw (IllegalArgumentException. "Input out of range"))
    :else (str/join " "
      (remove nil?
        [(when (>= num 1e9)
           (str (format-999 (quot num 1e9)) " billion"))
         (when (>= (mod num 1e9) 1e6)
           (str (format-999 (quot (mod num 1e9) 1e6)) " million"))
         (when (>= (mod num 1e6) 1e3)
           (str (format-999 (quot (mod num 1e6) 1e3)) " thousand"))
         (when (pos? (mod num 1e3))
           (format-999 (mod num 1e3)))]))))
