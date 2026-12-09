{
  is_isogram: (phrase) ->
    letters = {}
    for c in phrase\lower!\gmatch('[a-z]')
      return false if letters[c]
      letters[c] = true
    true
}
