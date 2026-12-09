function sieve(limit)
    is_prime = [true for _ in 1 : limit]
    result = []
    for i in 2 : limit
        if is_prime[i]
            push!(result, i)
            for j in i * 2 : i : limit
                is_prime[j] = false
            end
        end
    end
    result
end
