var ALLERGENS = ["eggs", "peanuts", "shellfish", "strawberries", "tomatoes", "chocolate", "pollen", "cats"]

class Allergies {
  
  construct new(value) {
    _list = (0...ALLERGENS.count).where{|i| (1 << i) & value > 0}.map{|i| ALLERGENS[i]}.toList
  }

  list() { _list }

  allergicTo(name) { _list.contains(name) }
}
