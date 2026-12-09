function collatz_steps(n::Int)::Int
    n < 1 && throw(DomainError("Input must be positive"))
    steps = 0
    while n > 1
        if iseven(n)
            n /= 2
        else
            n = 3n + 1
        end
        steps += 1
    end
    steps
end
