(ns largest-series-product)

(defn largest-product [span s]
  (let [digits (mapv #(let [parsed (Character/digit % 10)] (when (< parsed 0) (throw (new Exception))) parsed) s)]
    (when (or (> span (count digits)) (< span 0)) (throw (new Exception)))
    (reduce max 0 (map (partial reduce * 1) (partition span 1 digits)))))
