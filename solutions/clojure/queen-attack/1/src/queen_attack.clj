(ns queen-attack (:require [clojure.string :refer [join]]))

(defn board-string [{w :w b :b}]
  (join
   (for [row (range 8)]
     (str 
      (join \space
       (for [col (range 8)]
         (condp = [row col]
           w \W
           b \B
           \_)))
      \newline))))

(defn can-attack [{[wr wc] :w [br bc] :b}] 
  (or 
   (= wr br)
   (= wc bc)
   (= (abs (- wr br)) (abs (- wc bc)))))
