(ns bob (:use [clojure.string :only (trim blank?)]))

(defn response-for [s]
  (if (blank? s) "Fine. Be that way!"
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
