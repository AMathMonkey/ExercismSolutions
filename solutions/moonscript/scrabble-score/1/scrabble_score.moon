mapping = do
  mapping = {}
  add_letters = (letters, score) ->
    for i = 1, #letters do mapping[letters\sub(i, i)] = score
  for pair in *{{'AEIOULNRST', 1}, {'DG', 2}, {'BCMP', 3}, {'FHVWY', 4}, {'K', 5}, {'JX', 8}, {'QZ', 10}}
    add_letters table.unpack pair
  mapping

{
  score: (word) ->
    sum = 0
    upper = word\upper!
    for i = 1, #word do sum += mapping[upper\sub(i, i)]
    sum
}
