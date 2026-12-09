class Anagram
  constructor: (source) -> 
    @word = source.toLowerCase()
    @sorted = @sort(@word)

  match: (targets) -> 
    for t in targets
      lower = t.toLowerCase()
      if lower isnt @word and @sort(lower) is @sorted then t
      else continue
    
  sort: (word) -> word.split('').sort().join('')

module.exports = Anagram
