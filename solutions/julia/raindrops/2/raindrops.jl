function raindrops(number)
    result = Channel() do ch
        for (f, s) in [(3, "Pling"), (5, "Plang"), (7, "Plong")]
            number % f == 0 && put!(ch, s)
        end
    end |> join
    isempty(result) ? string(number) : result 
end
