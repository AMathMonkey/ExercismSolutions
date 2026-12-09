function advance(sequence robot)
  switch robot[3] do
    case "north" then robot[2] += 1
    case "east" then robot[1] += 1
    case "south" then robot[2] -= 1
    case "west" then robot[1] -= 1
  end switch
  return robot
end function

function turn(integer char, sequence facing)
  switch facing do
    case "north" then
      if char = 'R' then return "east" else return "west" end if
    case "east" then
      if char = 'R' then return "south" else return "north" end if
    case "south" then
      if char = 'R' then return "west" else return "east" end if
    case "west" then
      if char = 'R' then return "north" else return "south" end if
  end switch
end function

public function move(sequence robot, sequence commands)
  for i = 1 to length(commands) do
    switch commands[i] do
      case 'L', 'R' then robot[3] = turn(commands[i], robot[3])
      case 'A' then robot = advance(robot)
    end switch
  end for
  return robot
end function
