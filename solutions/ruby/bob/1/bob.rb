class Bob
  def self.hey remark
    remark.strip!
    return 'Fine. Be that way!' if remark.empty?
    question = remark[-1] == '?'
    yelling = remark.match?(/[A-Za-z]/) && !remark.match?(/[a-z]/)
    if question && yelling
      %q{Calm down, I know what I'm doing!}
    elsif question
      'Sure.'
    elsif yelling
      'Whoa, chill out!'
    else
      'Whatever.'
    end
  end
end
