{
  count_words: (sentence) ->
    counts = {}
    for word in sentence\lower!\gmatch "[%a%d']+"
      trimmed = word\match "^[^%a%d]*(.-)[^%a%d]*$"
      counts[trimmed] = (counts[trimmed] or 0) + 1 unless #trimmed == 0
    counts
}
