class FlattenArray
  @flatten: (values) ->
    result = []
    for v in values
        if Array.isArray(v) then result.push(@flatten(v)...)
        else if v? then result.push(v)
    result

module.exports = FlattenArray
