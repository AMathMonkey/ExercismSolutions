var Accumulate = Fn.new { |list, fn|
  var result = []
  for (x in list) result.add(fn.call(x))
  return result
}