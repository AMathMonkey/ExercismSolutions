include std/sequence.e
include std/search.e

constant PLAYERS = "XO"

function findWinners(sequence board)
  sequence result = {}
  for players_i = 1 to length(PLAYERS) do
    integer player = PLAYERS[players_i]
    sequence winningLines = board & columnize(board) & {{board[1][1], board[2][2], board[3][3]}} & {{board[1][3], board[2][2], board[3][1]}}
    for row_i = 1 to length(winningLines) do
      sequence row = winningLines[row_i]
      if not find(0, row = player) then
        result = add_item(player, result)
      end if
    end for
  end for
  return result
end function

public function gamestate(sequence board)
  sequence flatBoard = flatten(board)
  integer xs = length(find_all('X', flatBoard))
  integer os = length(find_all('O', flatBoard)) 
  sequence winners = findWinners(board)
  if length(winners) > 1 then
    return "Impossible board: game should have ended after the game was won"
  end if
  if xs > os + 1 then
    return "Wrong turn order: X went twice"
  end if 
  if os > xs then
    return "Wrong turn order: O started"
  end if
  if length(winners) then
    return "win"
  end if
  if not find(' ', flatBoard) then
    return "draw"
  end if
  return "ongoing"
end function
