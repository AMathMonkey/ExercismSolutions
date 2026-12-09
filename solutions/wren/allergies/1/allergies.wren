var MAPPINGS = ["eggs", "peanuts", "shellfish", "strawberries", "tomatoes", "chocolate", "pollen", "cats"]

class Allergies {
  
  construct new(value) {
    _list = (0..7).reduce([]) {|acc, i| acc + ((1 << i) & value > 0 ? [MAPPINGS[i]] : [])}
  }

  list() { _list }

  allergicTo(name) { _list.contains(name) }
}