(ns gigasecond (:import java.time.LocalDateTime java.time.temporal.ChronoUnit))

(def ^:private getter (juxt #(.getYear %) #(.getMonthValue %) #(.getDayOfMonth %)))

(defn from [year month day]
  (getter (.plus (LocalDateTime/of year month day 0 0 0) 1000000000 ChronoUnit/SECONDS)))
