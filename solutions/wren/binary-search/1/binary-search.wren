class BinarySearch {
  static find(values, target) {
    var left = 0
    var right = values.count - 1
    while (left <= right) {
      var middle = left + ((right - left) / 2).floor
      if (values[middle] == target) {
        return middle
      } else if (values[middle] < target) {
        left = middle + 1
      } else {
        right = middle - 1
      } 
    }
    Fiber.abort("value not in list")
  }
}
