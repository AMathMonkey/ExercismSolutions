class RunLengthEncoding
  def self.encode(s)
    res = ''
    prev = nil
    count = 0
    maybe_add = ->() do
      if count == 1
        res << prev
      elsif count > 1
        res << count.to_s << prev
      end
    end
    s.each_char do |c|
      if c == prev
        count += 1
      else
        maybe_add.()
        prev = c
        count = 1
      end
    end
    maybe_add.()
    res
  end

  def self.decode(s)
    res = ''
    num = ''
    s.each_char do |c|
      if c =~ /[0-9]/
        num << c
      else
        (num.empty? ? 1 : num.to_i).times do 
          res << c
        end
        num.clear
      end
    end
    res
  end
end
