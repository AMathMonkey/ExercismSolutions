(ns beer-song (:require [clojure.string :as str]))

(defn bottles-of-beer [bottles]
  (str (if (zero? bottles) "no more" bottles) " bottle" (if (= bottles 1) "" "s") " of beer"))

(defn line1 [bottles]
  (let [fragment (bottles-of-beer bottles)]
    (str (if (zero? bottles) (str/replace-first fragment \n \N) fragment) " on the wall, " fragment ".")))

(defn line2 [bottles]
  (let [zero (zero? bottles)]
    (str 
     (if zero
       "Go to the store and buy some more"
       (str "Take " (if (= bottles 1) "it" "one") " down and pass it around"))
     ", "
     (bottles-of-beer (if zero 99 (dec bottles))) " on the wall.")))

(defn verse
  "Returns the nth verse of the song."
  [num]
  (str (line1 num) \newline (line2 num) \newline))

(defn sing
  "Given a start and an optional end, returns all verses in this interval. If
  end is not given, the whole song from start is sung."
  ([start] (sing start 0))
  ([start end] (str/join \newline (map verse (range start (dec end) -1)))))
