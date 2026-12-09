use context starter2024

provide: steps end

fun steps(n) block:
  when n < 1: raise("Only positive numbers are allowed") end
  fun recur(shadow n, acc):
    ask:
      | n == 1 then: acc
      | num-modulo(n, 2) == 0 then: recur(n / 2, acc + 1)
      | otherwise: recur((3 * n) + 1, acc + 1)
    end
  end
  recur(n, 0)
end
