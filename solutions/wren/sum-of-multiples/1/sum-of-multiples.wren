class SumOfMultiples {
  static sum(factors, limit) {
    var nums = {}
    for (f in factors) {
      if (f < 1) continue
      var f1 = f
      while (f1 < limit) {
        nums[f1] = null
        f1 = f1 + f
      }
    }
    return nums.keys.reduce(0) {|acc, i| i + acc}
  }
}
