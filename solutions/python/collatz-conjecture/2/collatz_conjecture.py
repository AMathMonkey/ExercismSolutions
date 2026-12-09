def steps(number):
    if number < 1: 
        raise ValueError("Only positive integers are allowed")
    res = 0
    while number > 1:
        number = number // 2 if number % 2 == 0 else number * 3 + 1
        res += 1
    return res
