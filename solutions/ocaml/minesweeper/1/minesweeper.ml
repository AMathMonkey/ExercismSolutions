let annotate inBoard = 
  let result = Array.of_list @@ List.map (fun s -> Array.of_seq @@ String.to_seq s) inBoard in
  let rows = Array.length result in
  let cols = if rows > 0 then Array.length result.(0) else 0 in
  
  let countMinesAt i j =
    let count = ref 0 in
    for x = -1 to 1 do
      for y = -1 to 1 do
        if i + x >= 0 && i + x < rows && j + y >= 0 && j + y < cols &&
          result.(i + x).(j + y) = '*' then
            count := !count + 1
      done
    done;
    !count in
    
  for i = 0 to rows - 1 do
    for j = 0 to cols - 1 do
      if result.(i).(j) <> '*' then
        let mines = countMinesAt i j in
        if mines > 0 then result.(i).(j) <- Char.chr (mines + Char.code '0')
    done
  done;
  Array.to_list (Array.map (fun arr -> String.of_seq @@ Array.to_seq arr) result)
