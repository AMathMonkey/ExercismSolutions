{
  transform: (legacy) ->
    result = {}
    for value, letters in pairs legacy
      v_int = math.tointeger(value)
      for letter in *letters
        result[letter\lower!] = v_int
    result
}
