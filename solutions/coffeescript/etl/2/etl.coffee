class Etl
  @transform: (legacy) ->
    Object.entries(legacy).reduce(
      (acc, [k, v]) ->
        kInt = parseInt(k, 10)
        Object.assign(Object.fromEntries([s.toLowerCase(), kInt] for s in v), acc)
      {})

module.exports = Etl
