class Series
  def initialize(string)
    @string = string
  end
  
  def slices(size)
    raise ArgumentError.new if size < 1 || size > @string.length
    (@string.length - size + 1).times.map {|i| @string[i, size]}
  end
end