class Etl
  @transform: (legacy) ->
    Object.fromEntries(Object.entries(legacy).reduce(
      (acc, [k, v]) -> acc.concat([s.toLowerCase(), +k] for s in v)
      []))

module.exports = Etl
