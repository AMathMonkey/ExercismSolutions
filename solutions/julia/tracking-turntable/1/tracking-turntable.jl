z(x, y) = complex(x, y)

euler(r, θ) = r * complex(cos(θ), sin(θ))

function rotate(x, y, θ)
    cmp = z(x, y)
    res = euler(abs(cmp), angle(cmp) + θ)
    (real(res), imag(res))
end

function rdisplace(x, y, r)
    cmp = z(x, y)
    res = euler(abs(cmp) + r, angle(cmp))
    (real(res), imag(res))
end

function findsong(x, y, r, θ)
    (x1, y1) = rotate(x, y, θ)
    rdisplace(x1, y1, r)
end
