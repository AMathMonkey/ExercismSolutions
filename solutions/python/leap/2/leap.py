def leap_year(year):
    divides_evenly = lambda n: year % n == 0
    return divides_evenly(4) and (not divides_evenly(100) or divides_evenly(400))
