include std/math.e

public function create(integer hours, integer minutes)
  return {mod(minutes + hours * 60, 1440)}
end function

public function toString(sequence clock)
  return sprintf("%02d:%02d", {floor(clock[1] / 60), mod(clock[1], 60)})
end function

public function add(sequence clock, integer minutes)
  return create(0, clock[1] + minutes)
end function

public function subtract(sequence clock, integer minutes)
  return add(clock, -minutes)
end function

public function equalClocks(sequence clock1, sequence clock2)
  return clock1[1] = clock2[1]
end function
