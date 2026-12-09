function raindrops(number)
    result = []
    for (f, s) in [(3, "Pling"), (5, "Plang"), (7, "Plong")]
        number % f == 0 && push!(result, s)
    end
    isempty(result) ? string(number) : join(result)
end
