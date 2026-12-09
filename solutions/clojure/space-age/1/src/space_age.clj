(ns space-age)

(defn- do-conversion [factor seconds]
  (/ seconds 31557600 factor))

(def on-mercury (partial do-conversion 0.2408467))
(def on-venus (partial do-conversion 0.61519726))
(def on-earth (partial do-conversion 1.0))
(def on-mars (partial do-conversion 1.8808158))
(def on-jupiter (partial do-conversion 11.862615))
(def on-saturn (partial do-conversion 29.447498))
(def on-uranus (partial do-conversion 84.016846))
(def on-neptune (partial do-conversion 164.79132))
