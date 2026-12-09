(ns all-your-base (:require [clojure.math :refer (pow)]))

(defn ipow [base exp]
  (int (pow base exp)))

(defn normalize-input [digits base]
  (when (> base 1)
    (loop [result 0
           i (dec (count digits))
           [digit & remaining] digits]
      (if-not digit result
        (when (and (>= digit 0) (< digit base))
          (recur
           (+ result (* digit (ipow base i)))
           (dec i)
           remaining))))))

(defn num-of-digits-needed [n base]
  (when (> base 1)
    (loop [base-power 1
           i 1]
      (if-not (<= base-power n)
        (dec i)
        (recur 
         (* base-power base)
         (inc i))))))

(defn convert [input-base digits output-base]
  (when-not (empty? digits)
    (when-let [normalized (normalize-input digits input-base)]
      (when-let [digits-needed (num-of-digits-needed normalized output-base)]
        (loop [result nil
               n normalized
               i 0]
          (if (= i digits-needed) (reverse (or result '(0)))
            (let [factor (ipow output-base (- digits-needed 1 i))]
              (recur 
               (cons (quot n factor) result)
               (rem normalized factor)
               (inc i)))))))))
