class StringUtil {
  static reverse(string) {
    var len = string.count
    if (len <= 1) return string
    var result = []
    for (i in len-1..0) result.add(string[i])
    return result.join()
  }
}
