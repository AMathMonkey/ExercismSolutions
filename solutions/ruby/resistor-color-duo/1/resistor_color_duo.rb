module ResistorColorDuo
  COLORS = %w(black brown red orange yellow green blue violet grey white)

  def self.value(arr)
    COLORS.index(arr[0]) * 10 + COLORS.index(arr[1])
  end
end
