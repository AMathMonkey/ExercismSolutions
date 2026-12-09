(ns squeaky-clean
  (:require [clojure.string :as str]))

(defn clean
  "Takes any input string and sanitizes it into a valid identifier"
  [s]
  (->
    s
    (str/replace \space \_)
    (str/replace #"[\u0000-\u001f\u007F-\u009F]" "CTRL")
    (str/replace #"-\p{L}" #(str (str/upper-case (get % 1))))
    (str/replace #"[^\p{L}_]" "")
    (str/replace #"[^\P{script=greek}\P{Ll}]" "")))
