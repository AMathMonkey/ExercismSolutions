(ns bob (:use clojure.string (trim)))

(defn response-for [s]
  (if (every? #(Character/isWhitespace %) s) "Fine. Be that way!"
    (let [st (trim s)
          question? (= \? (last st))
          all-caps? (and 
                     (not-any? #(Character/isLowerCase %) st)
                     (some #(Character/isLetter %) st))]
      (cond
        (and all-caps? question?) "Calm down, I know what I'm doing!"
        question? "Sure."
        all-caps? "Whoa, chill out!"
        :else "Whatever."))))
