var BASE = "A".bytes[0]

class Diamond {
  static rows(letter) {
    var max = letter.bytes[0] - BASE
    var result = []
    for (rowNum in 0 .. max) result.add(getRow(rowNum, max))
    if (result.count - 2 >= 0) result.addAll(result[result.count - 2 .. 0])
    return result
  }

  static getRow(rowNum, max) {
    var right = []
    for (i in 0 .. max) right.add(i == rowNum ? String.fromByte(i + BASE) : " ")
    var result = right.count - 1 >= 1 ? right[right.count - 1 .. 1] : []
    result.addAll(right)
    return result.join()
  }
}
