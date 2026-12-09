keep(values, predicate) = [v for v in values if predicate(v)]

discard(values, predicate) = [v for v in values if !predicate(v)]
