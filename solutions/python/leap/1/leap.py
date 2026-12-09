def divides_evenly(divisor, dividend):
    return divisor % dividend == 0

def leap_year(year):
    return divides_evenly(year, 4) and (not divides_evenly(year, 100) or divides_evenly(year, 400))
