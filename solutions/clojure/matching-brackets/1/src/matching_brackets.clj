(ns matching-brackets)

(def ^:private not-false-but-empty (every-pred (complement false?) empty?))

(defn- get-opening [closing]
  (case closing
    \] \[
    \} \{
    \) \())

(defn valid? [s]
  (not-false-but-empty
   (reduce 
    (fn [stack c]
      (case c
        (\[ \{ \() (cons c stack)
        (\] \} \)) (if-not (= (first stack) (get-opening c)) (reduced false) (rest stack))
        stack))
    nil
    s)))
