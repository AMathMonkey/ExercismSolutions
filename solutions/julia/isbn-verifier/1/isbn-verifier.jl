struct ISBN
    digits::Array{Int}
    function ISBN(s::String)
        mult = 10
        digits = []
        sum = 0
        for c in s
            if isdigit(c)
                mult < 1 && throw(DomainError(s))
                d = parse(Int, string(c))
                sum += d * mult
                mult -= 1
                push!(digits, d)
            elseif c == 'X' && mult == 1
                push!(digits, 10)
                sum += 10
                mult -= 1
            elseif c != '-'
                throw(DomainError(s))
            end
        end
        (sum % 11 == 0 && length(digits) == 10) || throw(DomainError(s))
        new(digits)
    end
end

Base.:(==)(a::ISBN, b::ISBN) = a.digits == b.digits
Base.hash(a::ISBN, h::UInt) = hash(a.digits, h)
