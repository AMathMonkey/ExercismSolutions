class CustomSet {
  static new() { new([]) }
  
  construct new(list) {
    _items = {}
    list.each {|v| add(v)}
  }

  isEmpty { _items.isEmpty }

  contains(v) { _items[v] != null }

  add(v) {
    _items[v] = ""
    return this
  }

  subset(other) {
    return toList.all {|v| other.contains(v) }
  }

  disjoint(other) {
    return toList.all {|v| !other.contains(v) }
  }

  eql(other) {
    if (count == other.count) {
      return toList.all { |v| other.contains(v) }
    }
    return false
  }

  union(other) {
    var result = CustomSet.new()
    toList.each {|v| result.add(v)}
    other.toList.each {|v| result.add(v)}
    return result
  }

  intersection(other) {
    var result = CustomSet.new()
    toList.each {|v| 
      if (other.contains(v)) result.add(v)
    }
    return result
  }

  difference(other) {
    var result = CustomSet.new()
    toList.each {|v|
      if (!other.contains(v)) result.add(v)
    }
    return result
  }

  toList { _items.keys.toList }

  count { _items.count }

  iterate(prev) { _items.iterate(prev) }

  iteratorValue(i) { _items.iteratorValue(i).key }
}
