module Yacht

type Category = 
    | Ones
    | Twos
    | Threes
    | Fours
    | Fives
    | Sixes
    | FullHouse
    | FourOfAKind
    | LittleStraight
    | BigStraight
    | Choice
    | Yacht

type Die =
    | One 
    | Two 
    | Three
    | Four 
    | Five 
    | Six

let dieValue = function
    | One -> 1
    | Two -> 2
    | Three -> 3
    | Four -> 4
    | Five -> 5
    | Six -> 6

let counts dice = Seq.countBy id dice |> Map.ofSeq

let sumCount dice num = Seq.filter ((=) num) dice |> Seq.sum

let score category dice =
    let dieValues = Seq.map dieValue dice
    match category with
        | Ones -> sumCount dieValues 1
        | Twos -> sumCount dieValues 2
        | Threes -> sumCount dieValues 3
        | Fours -> sumCount dieValues 4
        | Fives -> sumCount dieValues 5
        | Sixes -> sumCount dieValues 6
        | FullHouse -> 
            let hash = counts dieValues
            if Map.count hash = 2 && (
                let v = Map.values hash |> Seq.head in v = 2 || v = 3
            ) then Seq.sum dieValues
            else 0
        | FourOfAKind ->
            let hash = counts dieValues
            if Map.count hash <= 2 then
                Map.toSeq hash 
                |> Seq.map (fun (k, v) -> if v >= 4 then k * 4 else 0)
                |> Seq.sum
            else 0
        | LittleStraight -> if Seq.sort dieValues |> List.ofSeq = [1; 2; 3; 4; 5] then 30 else 0
        | BigStraight -> if Seq.sort dieValues |> List.ofSeq = [2; 3; 4; 5; 6] then 30 else 0
        | Choice -> Seq.sum dieValues
        | Yacht -> 
            let hash = counts dieValues
            if Map.count hash = 1 then 50 else 0
