ALLERGENS = ['eggs', 'peanuts', 'shellfish', 'strawberries', 'tomatoes', 'chocolate', 'pollen', 'cats']

class Allergies
  
  constructor: (score) ->
    @myList = (a for a, i in ALLERGENS when score & (1 << i))

  allergicTo: (candidate) -> candidate in @myList

  list: () -> @myList

module.exports = Allergies
