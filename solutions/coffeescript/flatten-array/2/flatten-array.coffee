class FlattenArray
  @flatten: (values) ->
    values.flatMap((v) => if Array.isArray(v) then @flatten(v) else v ? [])

module.exports = FlattenArray
