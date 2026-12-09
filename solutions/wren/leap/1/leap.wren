class Year {
  static isLeap(n) {
    var dividesEvenly = Fn.new {|x| n % x == 0}
    return dividesEvenly.call(4) && (!dividesEvenly.call(100) || dividesEvenly.call(400))
  }
}
