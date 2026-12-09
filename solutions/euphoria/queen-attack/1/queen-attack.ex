include std/math.e

public type queen(sequence position)
  -- `not find(0, seq)` is like `all(seq)`
  return not find(0, position >= 0 and position <= 7)
end type

public function can_attack(queen white_queen, queen black_queen)
  -- `find(1, seq)` is like `any(seq)`
  return find(1, white_queen = black_queen) or
    abs(white_queen[1] - black_queen[1]) = abs(white_queen[2] - black_queen[2])
end function
