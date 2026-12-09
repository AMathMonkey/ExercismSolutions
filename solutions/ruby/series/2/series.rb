class Series
  def initialize(string)
    @string = string
  end
  
  def slices(size)
    raise ArgumentError.new if size < 1 || size > @string.length
    (0 .. @string.length - size).map {|i| @string[i, size]}
  end
end