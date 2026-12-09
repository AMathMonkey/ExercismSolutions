class BinarySearch
  constructor: (@values) ->

  find: (value) ->
    start = 0
    end = @values.length - 1
    while start <= end
      middle = start + Math.floor((end - start) / 2)
      return middle if @values[middle] == value
      if @values[middle] > value
        end = middle - 1
      else
        start = middle + 1
    throw new Error('value not in array')

module.exports = BinarySearch
