MAPPINGS = {
    3: 'Pling',
    5: 'Plang',
    7: 'Plong',
}

def convert(number):
    return "".join(s for n, s in MAPPINGS.items() if number % n == 0) or str(number)
