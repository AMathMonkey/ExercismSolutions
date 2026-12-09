class Affine

  def initialize(a, b)
    raise ArgumentError.new unless a.gcd(26) == 1
    @a = a
    @b = b
    @mmi = (0..25).find { @a * _1 % 26 == 1 }
  end

  def encode(str)
    str.downcase.each_char.grep(/[a-z]|[0-9]/)
      .map.with_index do |c, i|
        (c =~ /[a-z]/ ? (((c.ord - 'a'.ord) * @a + @b) % 26 + 'a'.ord).chr : c) + (i % 5 == 4 ? ' ' : '')
      end.join.rstrip
  end

  def decode(str)
    str.each_char.filter_map do |c|
      c =~ /[0-9]/ ? c : c =~ /[a-z]/ ? (@mmi * (c.ord - 'a'.ord - @b) % 26 + 'a'.ord).chr : nil
    end.join
  end
  
end
