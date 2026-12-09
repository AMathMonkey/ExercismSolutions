{
  abbreviate: (phrase) ->
    table.concat(
      for word in phrase\upper!\gsub('-', ' ')\gmatch('%S+')
        word\match '[%a%d]'
    )
}
