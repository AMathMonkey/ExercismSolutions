sort = (word) -> word.split('').sort().join('')

class Anagram
  constructor: (source) -> 
    @word = source.toLowerCase()
    @sorted = sort(@word)

  match: (targets) -> 
    valid = (target) => 
      lower = t.toLowerCase()
      lower isnt @word and sort(lower) is @sorted
    t for t in targets when valid(t)

module.exports = Anagram
