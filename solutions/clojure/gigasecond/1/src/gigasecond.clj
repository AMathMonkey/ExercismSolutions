(ns gigasecond)

(defn from [year month day]
  (let [src (java.time.LocalDateTime/of year month day 0 0 0)
        result (.plus src 1000000000 java.time.temporal.ChronoUnit/SECONDS)]
    [(.getYear result) (.getMonthValue result) (.getDayOfMonth result)]))
