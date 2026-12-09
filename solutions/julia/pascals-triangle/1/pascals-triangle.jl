function triangle(n)
    n < 0 && throw(DomainError(n))
    result = []
    prev = []
    for _ in 1:n
        prev = next_row(prev)
        push!(result, prev)
    end
    result
end

function next_row(prev)
    isempty(prev) ? [1] : [0; prev] .+ [prev; 0]
end
