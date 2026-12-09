class Allergies
  @ALLERGIES: ['eggs', 'peanuts', 'shellfish', 'strawberries', 'tomatoes', 'chocolate', 'pollen', 'cats']
  
  constructor: (score) ->
    @myList = (a for a, i in @constructor.ALLERGIES when score & (1 << i))

  allergicTo: (candidate) -> candidate in @myList

  list: () -> @myList

module.exports = Allergies
