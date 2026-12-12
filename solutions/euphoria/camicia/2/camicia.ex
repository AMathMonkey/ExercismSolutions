include std/sequence.e
include std/map.e

enum A, B

constant NUMBERS = {"2", "3", "4", "5", "6", "7", "8", "9", "10"}
constant PLACEHOLDER = "X"
constant PAYMENT_CARDS = {"J", "Q", "K", "A"}

function normalize_hand(sequence hand, sequence unused = {})
  for i = 1 to length(hand) do
    if find(hand[i], NUMBERS) then
      hand[i] = PLACEHOLDER
    end if
  end for
  return hand
end function

function swap(integer turn)
  switch turn do
  case A then return B
  case B then return A
  end switch
end function

function result(sequence status, integer cards, integer tricks)
  return {{"status", status}, {"cards", cards}, {"tricks", tricks}}
end function

enum TC_STATUS_SUCCESS, TC_STATUS_FAIL
enum TC_STATUS, TC_CARD, TC_NEW_HAND
function get_top_card(sequence hand)
  if length(hand) = 0 then
    return {TC_STATUS_FAIL}
  end if
  return {TC_STATUS_SUCCESS, hand[1], slice(hand, 2)}
end function

enum PP_STATUS_PAID, PP_STATUS_SWITCHED, PP_STATUS_ABORTED
enum PP_STATUS, PP_SUBPILE, PP_NEW_HAND, PP_NEW_PENALTY
function pay_penalty(sequence player, integer penalty)
  sequence subpile = {}
  for i = 1 to penalty do
    sequence top_card_result = get_top_card(player)
    if top_card_result[TC_STATUS] = TC_STATUS_FAIL then
      return {PP_STATUS_ABORTED, subpile, player, 0}
    else
      player = top_card_result[TC_NEW_HAND]
      sequence card = top_card_result[TC_CARD]
      subpile = append(subpile, card)
      integer new_penalty = find(card, PAYMENT_CARDS)
      if new_penalty then
        return {PP_STATUS_SWITCHED, subpile, player, new_penalty}
      end if
    end if
  end for
  return {PP_STATUS_PAID, subpile, player, 0}
end function

public function simulateGame(sequence playerA, sequence playerB)
  map states = new()
  integer cards = 0
  integer tricks = 0
  integer turn = A
  sequence players = apply({playerA, playerB}, routine_id("normalize_hand"))
  while length(players[A]) > 0 and length(players[B]) > 0 do
    if has(states, {players, turn}) then
      return result("loop", cards, tricks)
    end if
    put(states, {players, turn}, 1)
    sequence pile = {}
    while 1 do
      sequence top_card_result = get_top_card(players[turn])
      if top_card_result[TC_STATUS] = TC_STATUS_FAIL then
        turn = swap(turn)
        players[turn] &= pile
        tricks += 1
        exit
      else
        players[turn] = top_card_result[TC_NEW_HAND]
        sequence card = top_card_result[TC_CARD]
        cards += 1
        integer penalty = find(card, PAYMENT_CARDS)
        pile = append(pile, card)
        if penalty then
          sequence pay_penalty_result
          loop do
            pay_penalty_result = pay_penalty(players[swap(turn)], penalty)
            pile &= pay_penalty_result[PP_SUBPILE]
            cards += length(pay_penalty_result[PP_SUBPILE])
            players[swap(turn)] = pay_penalty_result[PP_NEW_HAND]
            switch pay_penalty_result[PP_STATUS] do
            case PP_STATUS_ABORTED, PP_STATUS_PAID then
              tricks += 1
              players[turn] &= pile
            case PP_STATUS_SWITCHED then
              penalty = pay_penalty_result[PP_NEW_PENALTY]
              turn = swap(turn)
            end switch
          until pay_penalty_result[PP_STATUS] != PP_STATUS_SWITCHED
          end loop
          exit
        else
          turn = swap(turn)
        end if
      end if
    end while
  end while
  return result("finished", cards, tricks)
end function
