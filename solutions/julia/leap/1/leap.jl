"""
    is_leap_year(year)

Return `true` if `year` is a leap year in the gregorian calendar.

"""
is_leap_year(year) = rem(year, 4) == 0 && (rem(year, 100) != 0 || rem(year, 400) == 0)
