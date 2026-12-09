class Isogram
  @isIsogram: (phrase) ->
    letters = phrase.toLowerCase().match(/[a-z]/g) ? []
    letters.length is new Set(letters).size

module.exports = Isogram
