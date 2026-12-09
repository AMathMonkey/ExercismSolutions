use context starter2024

provide: score end

fun score(x, y):
  dist = num-sqrt((x * x) + (y * y))
  ask:
    | dist > 10 then: 0
    | dist > 5 then: 1
    | dist > 1 then: 5
    | otherwise: 10
  end
end
