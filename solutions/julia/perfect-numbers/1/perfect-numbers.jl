function aliquot(n)
    n < 1 && throw(DomainError("n must be a natural number"))
    sum(x for x in 1:1:n-1 if n % x == 0)
end

isperfect(n) = aliquot(n) == n
isabundant(n) = aliquot(n) > n
isdeficient(n) = aliquot(n) < n
